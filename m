From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl-ep: init at 2.30.7-1
Date: Sat, 08 Aug 2026 20:16:36 +0000
Message-ID: <550538.rc3741533216@nixpkgs.nixlore.dev>
In-Reply-To: <550538.patch.51ddddecd17e@nixpkgs.nixlore.dev>
References: <550538@nixpkgs.nixlore.dev> <550538.patch.51ddddecd17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550538#discussion_r3741533216
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nccl-ep.nix b/pkgs/development/cuda-modules/packages/nccl-ep.nix
> @@ -0,0 +1,96 @@
> [...]
> +  #  # it to always provide a known-compatible compiler. Override the
> +  #  # upstream Makefile (we patch it out for `nccl` as well).
> +  #  ''
> +  #    #
> +  #    substituteInPlace Makefile \
> +  #      --replace-fail '-ccbin $(CXX) ' ""
> +  #  '';
> +

To be removed?
