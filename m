From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uniffi-bindgen: init at 0.32.2
Date: Thu, 29 Oct 2026 22:00:50 +0000
Message-ID: <579946.rc4418358348@nixpkgs.nixlore.dev>
In-Reply-To: <579946.rc4403607274@nixpkgs.nixlore.dev>
References: <579946@nixpkgs.nixlore.dev> <579946.rc4403607274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579946#discussion_r4418358348
X-GitHub-Login: sheeeng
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

@223740, please follow @SuperSandro2000's suggestions as he is more experienced in this project.
