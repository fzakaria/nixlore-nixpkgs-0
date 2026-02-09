From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Mon, 09 Feb 2026 14:22:08 +0000
Message-ID: <488386.rc2782921557@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2782921557
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pymcuprog/package.nix b/pkgs/by-name/py/pymcuprog/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "microchip-pic-avr-tools";
> +    repo = "pymcuprog";
> +    rev = "e2fa9a7f0b9cc413367c51b9ccf19d93cdca6c8";
> +    sha256 = "sha256-RmFGQ6LbuwwM/WHr01nYGZYoWG7Qbasz/TL4r8l1NUk";
> +  };
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
