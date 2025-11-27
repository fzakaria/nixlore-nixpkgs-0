From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.htpy: init 25.12.0
Date: Thu, 27 Nov 2025 19:23:18 +0000
Message-ID: <465708.rc2569830947@nixpkgs.nixlore.dev>
In-Reply-To: <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
References: <465708@nixpkgs.nixlore.dev> <465708.patch.ab246daf4616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465708#discussion_r2569830947
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htpy/default.nix b/pkgs/development/python-modules/htpy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-y9L3diWTTclpG+rbnpnBkLExBix/6Y/gkBeLgbT39gk=";
> +  };
> +
> +  build-system = [
> +    hatchling
> +    hatch-vcs
> +  ];

where did you get Hatchling from? it uses setuptools: https://github.com/pelme/htpy/blob/54fc390ead71fd84265e31513d481c584473955d/pyproject.toml#L64-L66
