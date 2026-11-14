From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sat, 14 Nov 2026 23:52:57 +0000
Message-ID: <588386.rc4576267093@nixpkgs.nixlore.dev>
In-Reply-To: <588386.rc4576176970@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.rc4576176970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4576267093
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,203 @@
> [...]
> +  buildPackages,
> +  targetPackages,
> +  # for testing
> +  callPackage,
> +
> +  # Parameters
> +  version,
> +  hash,

That's a good rationale I hadn't thought of, made that change!
