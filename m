From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uniffi-bindgen: init at 0.32.2
Date: Fri, 13 Nov 2026 16:48:03 +0000
Message-ID: <579946.rc4566097679@nixpkgs.nixlore.dev>
In-Reply-To: <579946.rc4403607274@nixpkgs.nixlore.dev>
References: <579946@nixpkgs.nixlore.dev> <579946.rc4403607274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579946#discussion_r4566097679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uniffi-bindgen/package.nix b/pkgs/by-name/un/uniffi-bindgen/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Multi-language bindings generator for Rust";
> +    homepage = "https://mozilla.github.io/uniffi-rs";
> +    changelog = "https://github.com/mozilla/uniffi-rs/blob/v${finalAttrs.version}/CHANGELOG.md";

Since it is lazy, that is only a problem if meta.changelog is evaluated and it can be overwritten, too.
