From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yb: 0.4.2 -> 0.5.2
Date: Mon, 12 Oct 2026 18:40:26 +0000
Message-ID: <572336.rc4251261848@nixpkgs.nixlore.dev>
In-Reply-To: <572336.rc4248559339@nixpkgs.nixlore.dev>
References: <572336@nixpkgs.nixlore.dev> <572336.rc4248559339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572336#discussion_r4251261848
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -78,81 +76,50 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      never leaves the YubiKey) and AES-256-GCM, and signed. Includes a
> +      guided setup (yb format), a health report of the YubiKey and the store
> +      (yb fsck), management key rotation, glob-pattern blob selection, and
> +      shell completions for bash, zsh, and fish.
>      '';
>      homepage = "https://github.com/douzebis/yb";
> -    changelog = "https://github.com/douzebis/yb/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/douzebis/yb/blob/v${finalAttrs.version}/CHANGELOG.md";

Yes, I'll apply `finalAttrs.src.rev`, thanks.
