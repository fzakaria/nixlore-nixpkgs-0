From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryfs: fix static build and tests
Date: Tue, 30 Jun 2026 18:19:00 +0000
Message-ID: <530314.rc3500973606@nixpkgs.nixlore.dev>
In-Reply-To: <530314.patch.f9ded06725fe@nixpkgs.nixlore.dev>
References: <530314@nixpkgs.nixlore.dev> <530314.patch.f9ded06725fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530314#discussion_r3500973606
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
> @@ -13,37 +13,30 @@
> [...]
>    pname = "cryfs";
>    version = "1.0.3";
>  
>    src = fetchFromGitHub {
>      owner = "cryfs";
>      repo = "cryfs";
> -    rev = version;
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
