From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: 2.3.2 -> 2.4.6
Date: Fri, 24 Apr 2026 10:17:51 +0000
Message-ID: <512794.rc3137022432@nixpkgs.nixlore.dev>
In-Reply-To: <512794.patch.30ee585c02df@nixpkgs.nixlore.dev>
References: <512794@nixpkgs.nixlore.dev> <512794.patch.30ee585c02df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512794#discussion_r3137022432
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
> @@ -63,6 +65,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/moonrepo/moon";
>      changelog = "https://github.com/moonrepo/moon/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ flemzord ];
> +    maintainers = with lib.maintainers; [ flemzord flupke ];

the formatter is still upset about this line
