From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: create empty cache output
Date: Fri, 17 Jul 2026 11:04:01 +0000
Message-ID: <542640.c5002522123@nixpkgs.nixlore.dev>
In-Reply-To: <542640@nixpkgs.nixlore.dev>
References: <542640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542640#issuecomment-5002522123
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> causing NixOS builds with `documentation.man.cache.enable` to fail.

Could you maybe extend this part of the commit message and justify this PR further? Is it builds with `documentation.man.cache.enable = true;` and maybe other related settings set to non-default values? Maybe if you could provide a reproducible image or even write a test it'd be great.
