From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 07:01:41 +0000
Message-ID: <519665.rc3232151893@nixpkgs.nixlore.dev>
In-Reply-To: <519665.patch.5c7ff6878be0@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev> <519665.patch.5c7ff6878be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#discussion_r3232151893
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -64,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      homepage = "https://github.com/zeroclaw-labs/zeroclaw";
>      changelog = "https://github.com/zeroclaw-labs/zeroclaw/blob/${finalAttrs.src.tag}/CHANGELOG.md";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ drupol ];
> +    maintainers = with lib.maintainers; [ nixosclaw ];

???
