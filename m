From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: 2.2 -> 4.0.2
Date: Mon, 15 Sep 2025 16:30:05 +0000
Message-ID: <443198.rc2349540760@nixpkgs.nixlore.dev>
In-Reply-To: <443198.patch.461412c02314@nixpkgs.nixlore.dev>
References: <443198@nixpkgs.nixlore.dev> <443198.patch.461412c02314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443198#discussion_r2349540760
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
> @@ -56,6 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
>    dontConfigure = true;
>    dontFixup = true;
>  
> +  preBuild = ''
> +    # Extract cosmocc to the expected location
> +    mkdir -p .cosmocc/3.9.2

Version number here seems fragile.
