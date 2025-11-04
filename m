From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] millisecond: init at 0.2.0
Date: Tue, 04 Nov 2025 22:55:05 +0000
Message-ID: <458519.rc2492257000@nixpkgs.nixlore.dev>
In-Reply-To: <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
References: <458519@nixpkgs.nixlore.dev> <458519.patch.ab2f82d14e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458519#discussion_r2492257000
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millisecond/package.nix b/pkgs/by-name/mi/millisecond/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pythonEnv = python313.withPackages (p: [
> +    p.pygobject3
> +  ]);
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "millisecond";
> +  version = "v0.2.0";

https://github.com/NixOS/nixpkgs/blob/0b51bc6b8ea8508120975938d21504a1bf1c2fed/pkgs/README.md?plain=1#L460-L468
