From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconfig-lsp: init at 0.4.0
Date: Tue, 20 Oct 2026 22:57:07 +0000
Message-ID: <567214.rc4331211193@nixpkgs.nixlore.dev>
In-Reply-To: <567214.patch.1b039a086396@nixpkgs.nixlore.dev>
References: <567214@nixpkgs.nixlore.dev> <567214.patch.1b039a086396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567214#discussion_r4331211193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconfig-lsp/package.nix b/pkgs/by-name/kc/kconfig-lsp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "0579ddd3760ccd243a828b40cfbcd496d33b7808";
> +    hash = "sha256-u3odBmcCXB1pCf92rWTlQwNRFHI4TUKd3OqIw+7Krq4=";
> +  };
> +
> +  cargoHash = "sha256-VIZqGSdHW1R0gczvfKY7BX55sFteamUR36XWoTJuJwE=";
> +
> +  meta = {
> +    description = "A language server for the Kconfig configuration language used in Linux, Zephyr, U-Boot, coreboot, and other projects.";

```suggestion
    description = "Language server for the Kconfig configuration language used in Linux, Zephyr, U-Boot, coreboot, and other projects";
```
