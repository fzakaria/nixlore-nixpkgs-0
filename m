From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Sat, 14 Feb 2026 10:50:35 +0000
Message-ID: <488386.rc2807338360@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2807338360
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymcuprog/default.nix b/pkgs/development/python-modules/pymcuprog/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pytestCheckHook
> +  ];
> +  pythonImportsCheck = [
> +    "pymcuprog"
> +  ];
> +
> +  meta = {
> +    description = "A Python utility for programming various Microchip MCU devices using Microchip CMSIS-DAP based debuggers";

```suggestion
    description = "Python utility for programming various Microchip MCU devices using Microchip CMSIS-DAP based debuggers";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
