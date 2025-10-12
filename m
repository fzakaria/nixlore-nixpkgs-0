From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapac: init at 0.9.3
Date: Sun, 12 Oct 2025 05:04:02 +0000
Message-ID: <428745.rc2423337936@nixpkgs.nixlore.dev>
In-Reply-To: <428745.patch.591fc655cb60@nixpkgs.nixlore.dev>
References: <428745@nixpkgs.nixlore.dev> <428745.patch.591fc655cb60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428745#discussion_r2423337936
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metapac/package.nix b/pkgs/by-name/me/metapac/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = ''
> +      metapac allows you to maintain a consistent set of packages
> +      across multiple machines. It also makes setting up a new system
> +      with your preferred packages from your preferred package
> +      managers much easier.
> +    '';
> +    homepage = "https://github.com/ripytide/metapac";
> +    changelog = with finalAttrs; "${meta.homepage}/blob/${src.tag}/CHANGELOG.md";

don't use meta.homepage like this. Just spell it out. use `finalAttrs.src.tag` too
