From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: silently fails to `--upgrade` on systems without channels
Date: Wed, 08 Apr 2026 23:10:28 +0000
Message-ID: <508102.c4210290600@nixpkgs.nixlore.dev>
In-Reply-To: <508102@nixpkgs.nixlore.dev>
References: <508102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508102#issuecomment-4210290600
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found out about this when a friend did exactly this and thought it worked to upgrade their system.

BTW, I know that this is not really intuitive but you shouldn't use `--upgrade` or `--upgrade-all` with Flakes. Ideally we would block usage of those flags in Flakes, but this is a behavior we inherited from `nixos-rebuild` and I assume blocking usage right now could break user expectations.

So yes, a warning is fair here.
