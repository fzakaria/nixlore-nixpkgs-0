From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeroclaw: add nixos module
Date: Mon, 16 Mar 2026 15:17:30 +0000
Message-ID: <500045.rc2941040883@nixpkgs.nixlore.dev>
In-Reply-To: <500045.rc2936671171@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev> <500045.rc2936671171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045#discussion_r2941040883
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -23,6 +23,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-6EVUk+wp3Rjhk/q2htXq41TMD+rGFO0nJbVWNbLWj5U=";
>    };
>  
> +  patches = [ ./serde-default-autonomyconfig.patch ];
> +

I think it's better (and usually faster) if you open another PR to do it. If you do it in here, it might take much longer before it gets merged because of the module review.
