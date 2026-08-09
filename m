From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl-ep: init at 2.30.7-1
Date: Sun, 09 Aug 2026 05:57:20 +0000
Message-ID: <550538.rc3742822806@nixpkgs.nixlore.dev>
In-Reply-To: <550538.rc3741533216@nixpkgs.nixlore.dev>
References: <550538@nixpkgs.nixlore.dev> <550538.rc3741533216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550538#discussion_r3742822806
X-GitHub-Login: thefossguy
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

Yep, that was an experiment that I was running. This is now fixed.
