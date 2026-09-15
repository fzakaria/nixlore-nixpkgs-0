From: "clementpoiret" <clementpoiret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibiman: 0.19.5 -> 0.15.0
Date: Tue, 15 Sep 2026 05:05:17 +0000
Message-ID: <563174.rc4012109310@nixpkgs.nixlore.dev>
In-Reply-To: <563174.patch.625b16602659@nixpkgs.nixlore.dev>
References: <563174@nixpkgs.nixlore.dev> <563174.patch.625b16602659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563174#discussion_r4012109310
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
> @@ -8,16 +8,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "bibiman";
> -  version = "0.19.5";
> +  version = "0.15.0";

That's a downgrade
