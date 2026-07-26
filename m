From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacsPackages.org
Date: Sun, 26 Jul 2026 13:56:38 +0000
Message-ID: <545949.c5083783915@nixpkgs.nixlore.dev>
In-Reply-To: <545949@nixpkgs.nixlore.dev>
References: <545949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545949#issuecomment-5083783915
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean we could introduce a script that strips the metadata in some deterministic way, so that it only errors on content diff. But in this case they also changed the version.inc file, so that wouldn't do much in this case
