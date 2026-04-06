From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexa: init at 0.2.73
Date: Mon, 06 Apr 2026 16:43:11 +0000
Message-ID: <504922.rc3040516642@nixpkgs.nixlore.dev>
In-Reply-To: <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
References: <504922@nixpkgs.nixlore.dev> <504922.patch.69175ad7ff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504922#discussion_r3040516642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexa/package.nix b/pkgs/by-name/ne/nexa/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      (darwinMinVersionHook "12.0")
> +    ]
> +    ++ lib.optionals enableVulkan [
> +      vulkan-loader
> +    ]
> +    ++ lib.optionals enableFfmpeg [
> +      ffmpeg_4.lib

New ffmpeg 4 use cases are not allowed to be added. Please update it to a newer ffmpeg version. For that we might also package an unreleased package.
