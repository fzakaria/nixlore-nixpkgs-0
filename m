From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.bcrypt
Date: Fri, 23 Jan 2026 15:21:13 +0000
Message-ID: <482970.c3790754281@nixpkgs.nixlore.dev>
In-Reply-To: <482970@nixpkgs.nixlore.dev>
References: <482970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482970#issuecomment-3790754281
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like *that* (previously now marked outdated comment) was not the fix. The previously noted commit was actually already in unstable.

Though I guess this could be the relevant issue:

 - https://github.com/NixOS/nixpkgs/issues/476822

I finally bisected the fix on staging (compared to staging-next) to:

 - https://github.com/NixOS/nixpkgs/pull/480005
 - See also: https://github.com/NixOS/nixpkgs/pull/480005#issuecomment-3787534057
