From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openspec: 1.4.1 -> 1.7.0
Date: Thu, 30 Jul 2026 21:21:00 +0000
Message-ID: <545699.rc3686323750@nixpkgs.nixlore.dev>
In-Reply-To: <545699.rc3686287547@nixpkgs.nixlore.dev>
References: <545699@nixpkgs.nixlore.dev> <545699.rc3686287547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545699#discussion_r3686323750
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
> @@ -13,26 +13,27 @@
>  
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "openspec";
> -  version = "1.4.1";
> +  version = "1.7.0";
> +  __structuredAttrs = true;

No worries. Done.
