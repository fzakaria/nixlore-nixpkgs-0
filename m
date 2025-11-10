From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firm: init at 0.5.0
Date: Mon, 10 Nov 2025 07:38:48 +0000
Message-ID: <454086.rc2509107841@nixpkgs.nixlore.dev>
In-Reply-To: <454086.rc2448581852@nixpkgs.nixlore.dev>
References: <454086@nixpkgs.nixlore.dev> <454086.rc2448581852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454086#discussion_r2509107841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firm/package.nix b/pkgs/by-name/fi/firm/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Text-based work management system for technologists";
> +    homepage = "https://github.com/42futures/firm";
> +    changelog = "https://github.com/42futures/firm/blob/${finalAttrs.src.tag}/CHANGES.md";

Either way should be fine.  The advantage of using `src.tag` here is so if the upstream changes versioning scheme, I don't have to manually edit the changelog string.
