From: "isac322" <isac322@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krema: init at 0.13.0
Date: Tue, 03 Nov 2026 04:13:23 +0000
Message-ID: <570731.rc4450846800@nixpkgs.nixlore.dev>
In-Reply-To: <570731.rc4446538777@nixpkgs.nixlore.dev>
References: <570731@nixpkgs.nixlore.dev> <570731.rc4446538777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570731#discussion_r4450846800
X-GitHub-Login: isac322
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krema/package.nix b/pkgs/by-name/kr/krema/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    kdePackages.plasma-workspace
> +    wayland
> +  ];
> +
> +  meta = {
> +    description = "Lightweight Wayland-native dock for KDE Plasma 6";
> +    homepage = "https://krema.bhyoo.com/";
> +    changelog = "https://github.com/isac322/krema/blob/v${finalAttrs.version}/CHANGELOG.md";

Applied in a5d264e82fc3. The package is now updated to v0.13.0, the package-related changes are squashed into a single krema: init at 0.13.0 commit, and the changelog URL now uses finalAttrs.src.tag.
