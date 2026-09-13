From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Sun, 13 Sep 2026 07:50:23 +0000
Message-ID: <560589.rc3999121344@nixpkgs.nixlore.dev>
In-Reply-To: <560589.patch.4f6865a0b251@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev> <560589.patch.4f6865a0b251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#discussion_r3999121344
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
> @@ -60,11 +62,15 @@ buildFHSEnv {
>        libnghttp2
>        nodejs_24
>        cacert
> +      gcc

Why do we need a C compiler at runtime?
