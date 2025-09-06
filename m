From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycayennelpp: init at 2.4.0
Date: Sat, 06 Sep 2025 18:30:59 +0000
Message-ID: <432342.rc2328160058@nixpkgs.nixlore.dev>
In-Reply-To: <432342.rc2296288582@nixpkgs.nixlore.dev>
References: <432342@nixpkgs.nixlore.dev> <432342.rc2296288582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432342#discussion_r2328160058
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycayennelpp/default.nix b/pkgs/development/python-modules/pycayennelpp/default.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  python3Packages,

Huh, I misremembered: aliases *are* disabled by default in nixpkgs-review!
