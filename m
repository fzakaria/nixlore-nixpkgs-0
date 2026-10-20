From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mutmut: 3.2.0 -> 3.8.0
Date: Tue, 20 Oct 2026 19:54:46 +0000
Message-ID: <571695.rc4329613357@nixpkgs.nixlore.dev>
In-Reply-To: <571695.rc4329578201@nixpkgs.nixlore.dev>
References: <571695@nixpkgs.nixlore.dev> <571695.rc4329578201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571695#discussion_r4329613357
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
> @@ -1,47 +1,52 @@
> [...]
> +      'uv_build>=0.12.3,<1' 'uv_build'
>    '';
> 
> -  doCheck = false;
> -
> -  build-system = with python3Packages; [ setuptools ];
> -
> -  dependencies = with python3Packages; [

I prefer being explicit.
