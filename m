From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:39:16 +0000
Message-ID: <430180.rc2249268218@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249268218
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certinfo-go/package.nix b/pkgs/by-name/ce/certinfo-go/package.nix
> @@ -28,7 +28,7 @@ buildGoModule rec {
>    meta = {
>      changelog = "https://github.com/paepckehh/certinfo/releases/tag/v${version}";
>      homepage = "https://paepcke.de/certinfo";
> -    description = "Tool to analyze and troubleshoot x.509 & ssh certificates, encoded keys, ...";
> +    description = "Tool to analyze and troubleshoot x.509 & ssh certificates, encoded keys";

Maybe `, etc`, but should not change the meaning
