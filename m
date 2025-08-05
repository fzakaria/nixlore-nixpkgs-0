From: "ayasa520" <ayasa520@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: various fixes
Date: Tue, 05 Aug 2025 06:09:32 +0000
Message-ID: <429140.c3153546842@nixpkgs.nixlore.dev>
In-Reply-To: <429140@nixpkgs.nixlore.dev>
References: <429140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429140#issuecomment-3153546842
X-GitHub-Login: ayasa520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Where is the attr, libcap being used?

It's not being used anywhere. I added these two dependencies for some unknown reason when I was building the Debian package in the early stages. I will remove them later.
