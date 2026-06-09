From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:48:44 +0000
Message-ID: <525997.rc3378202552@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3378087084@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3378087084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378202552
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5533,6 +5533,14 @@ self: super: with self; {
> [...]
>  
> +  fdp-scan = callPackage ../development/python-modules/fdp-scan {
> +    src = pkgs.callPackage ../by-name/pr/prototools/src.nix { };
> +    distInfoMetadata = pkgs.callPackage ../by-name/pr/prototools/make-dist-info.nix {
> +      pname = "fdp-scan";
> +      version = "0.2.0";
> +    };
> +  };

Fixed.
