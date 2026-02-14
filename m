From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Sat, 14 Feb 2026 15:14:05 +0000
Message-ID: <488386.rc2807574995@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.23e1bfe1cd94@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.23e1bfe1cd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2807574995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyedbglib/default.nix b/pkgs/development/python-modules/pyedbglib/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "microchip-pic-avr-tools";
> +    repo = "pyedbglib";
> +    # the repo currently does not tag releases, so using the
> +    # commit ID for now
> +    rev = "9bbeceba942772ef31b9c059b761460a782313e";
> +    sha256 = "sha256-iZB/+JEBy5n1zfajmJmEqRVQ2hPzJD/U85SvmyFiGhc=";

```suggestion
    hash = "sha256-iZB/+JEBy5n1zfajmJmEqRVQ2hPzJD/U85SvmyFiGhc=";
```
