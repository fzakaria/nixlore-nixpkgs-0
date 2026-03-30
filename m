From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] granted: 0.38.0 -> 0.39.0
Date: Mon, 30 Mar 2026 16:45:43 +0000
Message-ID: <504704.rc3010967894@nixpkgs.nixlore.dev>
In-Reply-To: <504704.rc3010964766@nixpkgs.nixlore.dev>
References: <504704@nixpkgs.nixlore.dev> <504704.rc3010964766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504704#discussion_r3010967894
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -11,27 +11,27 @@
> [...]
> -  version = "0.38.0";
> +  version = "0.39.0";
>  
>    src = fetchFromGitHub {
> -    owner = "common-fate";
> +    owner = "fwdcloudsec";
>      repo = "granted";
>      rev = "v${finalAttrs.version}";

This is a non-blocking change, but since you already modified the file, it would be nice to update this as well.
