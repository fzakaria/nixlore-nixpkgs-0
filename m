From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 09 Oct 2026 15:33:03 +0000
Message-ID: <572133.rc4231809858@nixpkgs.nixlore.dev>
In-Reply-To: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev> <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#discussion_r4231809858
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +  );
> +
> +  crossCompilers = {
> +    aarch64 = pkgsCross.aarch64-embedded.stdenv.cc;
> +    riscv64 = pkgsCross.riscv64-embedded.stdenv.cc;
> +    x86_64 = pkgsCross.x86_64-embedded.stdenv.cc;
> +  };
> +

pkgsCross should not be named in any package definitions that are reachable from release.nix
