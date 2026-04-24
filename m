From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 1.2.3 -> 1.2.4
Date: Fri, 24 Apr 2026 12:35:53 +0000
Message-ID: <513068.rc3137708379@nixpkgs.nixlore.dev>
In-Reply-To: <513068.patch.fa95d7818af9@nixpkgs.nixlore.dev>
References: <513068@nixpkgs.nixlore.dev> <513068.patch.fa95d7818af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513068#discussion_r3137708379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-du/package.nix b/pkgs/by-name/ni/nix-du/package.nix
> @@ -3,36 +3,34 @@
> [...]
>    buildInputs = [
> -    boost
> -    nixVersions.nix_2_28
> -    nlohmann_json
> -  ];
> +    nixImplem
> +  ]
> +  ++ nixImplem.buildInputs;

```suggestion
    nix
  ]
  ++ nix.buildInputs;
```
