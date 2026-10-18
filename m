From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: Debloat
Date: Sun, 18 Oct 2026 18:42:03 +0000
Message-ID: <575701.rc4308228618@nixpkgs.nixlore.dev>
In-Reply-To: <575701.patch.fb2ab5cffd1d@nixpkgs.nixlore.dev>
References: <575701@nixpkgs.nixlore.dev> <575701.patch.fb2ab5cffd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575701#discussion_r4308228618
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
> @@ -33,7 +32,7 @@ buildDotnetModule rec {
>      npmHooks.npmConfigHook
>    ];
>  
> -  runtimeDeps = [ mono ];
> +  # runtimeDeps = [ mono ];

```suggestion
```
