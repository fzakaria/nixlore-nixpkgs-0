From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pymcuprog: init at 3.19.4.61, pyedbglib: init at 2.24.2.18
Date: Mon, 09 Feb 2026 14:06:15 +0000
Message-ID: <488386.rc2782839164@nixpkgs.nixlore.dev>
In-Reply-To: <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
References: <488386@nixpkgs.nixlore.dev> <488386.patch.12c68a34acef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488386#discussion_r2782839164
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pymcuprog/package.nix b/pkgs/by-name/py/pymcuprog/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    appdirs
> +    pyedbglib
> +  ];
> +
> +  meta = {
> +    description = "Low-level protocol library for communicating with Microchip CMSIS-DAP based debuggers";
> +    mainProgram = "pymcuprog";
> +    homepage = "https://github.com/microchip-pic-avr-tools/pyedbglib";

```suggestion
    homepage = "https://github.com/microchip-pic-avr-tools/pymcuprog";
    changelog = "https://github.com/microchip-pic-avr-tools/pymcuprog/blob/main/CHANGELOG.md"
```
