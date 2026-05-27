From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Wed, 27 May 2026 21:29:02 +0000
Message-ID: <524984.rc3313949948@nixpkgs.nixlore.dev>
In-Reply-To: <524984.patch.551ba38c4af4@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.patch.551ba38c4af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3313949948
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix b/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
> @@ -27,6 +27,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/nim65s/jbz";
>      changelog = "https://github.com/nim65s/jbz/releases/tag/${finalAttrs.src.tag}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ PerchunPak ];

I removed `meta.maintainers` everywhere because I already set it in the wrapper
