From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcad: init at version 0.5.0
Date: Fri, 19 Jun 2026 01:05:59 +0000
Message-ID: <533059.rc3439727781@nixpkgs.nixlore.dev>
In-Reply-To: <533059.rc3438588650@nixpkgs.nixlore.dev>
References: <533059@nixpkgs.nixlore.dev> <533059.rc3438588650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533059#discussion_r3439727781
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    sha256 = "sha256-2164ynL01cLv5/D1FkcZpuBXTHPMjbpeaPPEZpmrSso=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    pkg-config
> +    llvmPackages.libclang

Yes, I was referring to libclang.
