From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bcachefs-tools: 1.31.7 -> 1.31.8
Date: Thu, 16 Oct 2025 16:20:35 +0000
Message-ID: <452314.rc2436635450@nixpkgs.nixlore.dev>
In-Reply-To: <452314.patch.80776b6dc9d0@nixpkgs.nixlore.dev>
References: <452314@nixpkgs.nixlore.dev> <452314.patch.80776b6dc9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452314#discussion_r2436635450
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
> @@ -38,11 +38,12 @@ stdenv.mkDerivation {
> [...]
> +      downloadPage
>        license
>        maintainers
>        platforms
>        ;
>  
> -    broken = !(lib.versionAtLeast kernel.version "6.16" && lib.versionOlder kernel.version "6.18");
> +    broken = !(lib.versionAtLeast kernel.version "6.16" && lib.versionOlder kernel.version "6.19");

I wonder if we should remove the upper limit here.
