From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: run upstream test suite
Date: Sun, 28 Jun 2026 22:00:25 +0000
Message-ID: <502025.rc3488600938@nixpkgs.nixlore.dev>
In-Reply-To: <502025.rc3488176871@nixpkgs.nixlore.dev>
References: <502025@nixpkgs.nixlore.dev> <502025.rc3488176871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502025#discussion_r3488600938
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keto/package.nix b/pkgs/by-name/ke/keto/package.nix
> @@ -1,48 +1,84 @@
> [...]
> -    rev = "v${version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-wRtz4RvJ7LxVnSLmXVZFGa9QXjcPnDNJxHKosbyTed0=";
>    };
>  
>    vendorHash = "sha256-B27aC4yXS36eOoq53+RWp0vq1Oqw2aR+gOjv0m+b/I4=";
>  
> +  __structuredAttrs = true;

I updated it. 

However, for what it's worth. Need to have a conversation about standardizing what should be whitespaced or not with nix formatting team. Ideally, I would like to have these types of changes settled when I run `nix fmt`
