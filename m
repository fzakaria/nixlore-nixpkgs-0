From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 22:21:43 +0000
Message-ID: <547493.rc3693692610@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3690421486@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3690421486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693692610
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-kjn/package.nix b/pkgs/by-name/ke/kenjutu-kjn/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "kenjutu-kjn";
> +  version = "0.2.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Yuki-bun";
> +    repo = "kenjutu";
> +    rev = "797c7a8f220d3202f7b94100a4e89721b3b2bf01";

Much appreciated,  and I absolutely understand both the scale and automation benefit of it :) 
I must've glanced over it, because otherwise I'd have done so from the start.

This has been adressed, I think, so  I'll be closing this thread. Thanks for the patience, explanation and kindness from you both!
