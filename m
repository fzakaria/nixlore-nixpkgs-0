From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.jisho-kanji-stroke-order: init at 1.1.3
Date: Tue, 22 Sep 2026 15:22:04 +0000
Message-ID: <544612.rc4073323662@nixpkgs.nixlore.dev>
In-Reply-To: <544612.patch.3254cad473d7@nixpkgs.nixlore.dev>
References: <544612@nixpkgs.nixlore.dev> <544612.patch.3254cad473d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544612#discussion_r4073323662
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanjivg/package.nix b/pkgs/by-name/ka/kanjivg/package.nix

From nixpkgs-vet:

> - Attribute `pkgs.kanjivg` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/ka/kanjivg/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> - Attribute `pkgs.kanjivg` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/ka/kanjivg/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
