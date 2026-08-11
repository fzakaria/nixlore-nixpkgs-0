From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Tue, 11 Aug 2026 09:57:47 +0000
Message-ID: <546715.rc3756931692@nixpkgs.nixlore.dev>
In-Reply-To: <546715.rc3752603470@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.rc3752603470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r3756931692
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlgg/package.nix b/pkgs/by-name/sq/sqlgg/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    integers
> +    odoc
> +    ounit
> +    ppx_deriving
> +    yojson
> +  ];
> +
> +  __structuredAttrs = true;

Done in https://github.com/NixOS/nixpkgs/pull/546715/commits/b7ecf48878c131c22f7c41ed041451dddc783964
