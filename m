From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeroclaw: add nixos module
Date: Sun, 15 Mar 2026 12:21:13 +0000
Message-ID: <500045.rc2936671171@nixpkgs.nixlore.dev>
In-Reply-To: <500045.patch.36bd01658545@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev> <500045.patch.36bd01658545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045#discussion_r2936671171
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

So you're adding a patch and you don't even explain why ? This is not gonna work like that, sorry.

Please add an explanation why this patch is required and why it needs to live in Nixpkgs and not in a PR upstream against the project itself.
