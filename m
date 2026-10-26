From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3}: init
Date: Mon, 26 Oct 2026 04:05:56 +0000
Message-ID: <445219.rc4373840240@nixpkgs.nixlore.dev>
In-Reply-To: <445219.patch.70ccbb6d143b@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev> <445219.patch.70ccbb6d143b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219#discussion_r4373840240
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smpp-twisted3/default.nix b/pkgs/development/python-modules/smpp-twisted3/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      -i 'pkgs/development/python-modules/${pname}/default.nix'
> +  '';
> +
> +  meta = {
> +    description = "SMPP 3.4 client built on Twisted";
> +    homepage = "https://pypi.org/project/smpp.twisted3";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ flokli ];

Please drop myself from here and find someone maintaining this.
