From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fix build with newer nodejs versions by bumping yauzl
Date: Mon, 29 Jun 2026 07:35:20 +0000
Message-ID: <536292.c4830057615@nixpkgs.nixlore.dev>
In-Reply-To: <536292@nixpkgs.nixlore.dev>
References: <536292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536292#issuecomment-4830057615
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to bring people's attention to #535845, which was submitted as a fix to `mailspring` in relation to this issue. If you ignore the use of ai, the pr is quite clever as in it bypasses the need to use `extract-zip`. It avoids zipping electron, just for `@electron/packager` to unzip electron again, which avoids patching lock files and saves some IO.
