From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Mon, 26 Oct 2026 11:18:09 +0000
Message-ID: <564215.rc4376629024@nixpkgs.nixlore.dev>
In-Reply-To: <564215.rc4365690505@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.rc4365690505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4376629024
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postPatch = ''
> +    rm -rf bin dist build *.egg-info
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    wheel

Removed  :smile:
