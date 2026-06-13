From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Sat, 13 Jun 2026 14:28:57 +0000
Message-ID: <507836.rc3408087314@nixpkgs.nixlore.dev>
In-Reply-To: <507836.rc3395216130@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.rc3395216130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3408087314
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -291,6 +301,7 @@ lib.makeScope
>          };
>  
>          musl-static = callPackage ./musl/static.nix {
> +          libgcc = gcc-latest;

Yes, you're right. I'll rebase and fix this shortly.
