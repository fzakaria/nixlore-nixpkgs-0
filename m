From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Fri, 27 Mar 2026 21:42:24 +0000
Message-ID: <504118.rc3003369649@nixpkgs.nixlore.dev>
In-Reply-To: <504118.patch.491f91291474@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.patch.491f91291474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3003369649
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  propagateBuildInputs = with pkgs; [ phylophlan ];
> +
> +  meta = {
> +    description = ''
> +      Computational tool for profiling the composition of
> +      microbial communities from metagenomic shotgun sequencing data'';

Description should be a single line. Other than that LGTM
