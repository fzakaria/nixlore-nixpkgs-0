From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC Beta 2
Date: Thu, 16 Oct 2025 20:21:26 +0000
Message-ID: <452317.rc2437369168@nixpkgs.nixlore.dev>
In-Reply-To: <452317.rc2436763284@nixpkgs.nixlore.dev>
References: <452317@nixpkgs.nixlore.dev> <452317.rc2436763284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452317#discussion_r2437369168
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
> @@ -41,23 +41,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    killall

Yes
