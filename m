From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] granted: 0.38.0 -> 0.39.0
Date: Mon, 30 Mar 2026 16:43:56 +0000
Message-ID: <504704.rc3010959460@nixpkgs.nixlore.dev>
In-Reply-To: <504704.rc3010955411@nixpkgs.nixlore.dev>
References: <504704@nixpkgs.nixlore.dev> <504704.rc3010955411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504704#discussion_r3010959460
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -87,8 +87,8 @@ buildGoModule (finalAttrs: {
>  
>    meta = {
>      description = "Easiest way to access your cloud";
> -    homepage = "https://github.com/common-fate/granted";
> -    changelog = "https://github.com/common-fate/granted/releases/tag/${finalAttrs.version}";
> +    homepage = "https://github.com/fwdcloudsec/granted";
> +    changelog = "https://github.com/fwdcloudsec/granted/releases/tag/${finalAttrs.version}";

Currently, the changelog URL returns 404s. Luckily adding `v` prefix fixes this.
