From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Fri, 10 Jul 2026 09:51:56 +0000
Message-ID: <502031.rc3557973726@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.4855a49b47af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3557973726
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,83 @@
> [...]
> +
> +  pythonRemoveDeps = [
> +    # Transitive dependency version pins, not direct imports
> +    "idna"
> +    "setuptools"
> +    "urllib3"
> +    "zipp"
> +  ];

Same here.
