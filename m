From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uniffi-bindgen: init at 0.32.2
Date: Thu, 29 Oct 2026 08:00:24 +0000
Message-ID: <579946.rc4409927485@nixpkgs.nixlore.dev>
In-Reply-To: <579946.rc4403607274@nixpkgs.nixlore.dev>
References: <579946@nixpkgs.nixlore.dev> <579946.rc4403607274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579946#discussion_r4409927485
X-GitHub-Login: 223740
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

https://github.com/user-attachments/assets/cea4f39b-8c9f-4b53-b3bd-43d1eadde8cb
I received this suggestion by @sheeeng in an earlier try to merge this - should this really be implemented?
https://github.com/NixOS/nixpkgs/issues/367739
