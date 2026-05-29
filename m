From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Nocturne: 1.1.1 -> 1.2.1
Date: Fri, 29 May 2026 00:29:54 +0000
Message-ID: <525332.rc3321387867@nixpkgs.nixlore.dev>
In-Reply-To: <525332.r4385664365@nixpkgs.nixlore.dev>
References: <525332@nixpkgs.nixlore.dev> <525332.r4385664365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525332#discussion_r3321387867
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
> @@ -2,94 +2,110 @@
> [...]
> +      pydbus
> +      strenum
> +      unidecode
> +      emoji
> +    ];
> +    doCheck = false;
> +  };
> +in

this is now in python3Packages
