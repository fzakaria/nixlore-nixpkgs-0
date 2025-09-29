From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: 0.19.1 -> 0.20.0
Date: Mon, 29 Sep 2025 12:36:46 +0000
Message-ID: <447008.rc2387785169@nixpkgs.nixlore.dev>
In-Reply-To: <447008.patch.b30033c7593f@nixpkgs.nixlore.dev>
References: <447008@nixpkgs.nixlore.dev> <447008.patch.b30033c7593f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447008#discussion_r2387785169
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -64,10 +65,10 @@ let
>        libz
>        cef
>        jdk17
> +      pkg-config

I saw that Adamcake added it in the README but there is no mention of `pkg-config` anywhere to be found in the new version (except in said README), will the package not build without it being added to `nativeBuildInputs` now?
