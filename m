From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.breeze: split out lib and bin outputs
Date: Fri, 23 Jan 2026 15:49:42 +0000
Message-ID: <482454.c3790908604@nixpkgs.nixlore.dev>
In-Reply-To: <482454@nixpkgs.nixlore.dev>
References: <482454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482454#issuecomment-3790908604
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It feels weird to do this kind of split and then maintain it going forward.

This split is consistent with the way [cmake hook](https://github.com/NixOS/nixpkgs/blob/d37bf8ff6e2c2eb935c053ed005bd7ae630cfce9/pkgs/by-name/cm/cmake/setup-hook.sh#L72-L80) splits regular packages. In the long run I would hope that the KDE specific hook is aligned with it so that there is no special code for this package.

(I've just realized that locale should go to `lib` as well, fixed that.)

> I would definitely take the first commit to staging.

Retargeted to staging
