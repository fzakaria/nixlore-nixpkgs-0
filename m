From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bite: 0.3 -> 0.43
Date: Sun, 17 May 2026 16:02:49 +0000
Message-ID: <521227.rc3254934533@nixpkgs.nixlore.dev>
In-Reply-To: <521227.patch.b17599a0313f@nixpkgs.nixlore.dev>
References: <521227@nixpkgs.nixlore.dev> <521227.patch.b17599a0313f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521227#discussion_r3254934533
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bite/package.nix b/pkgs/by-name/bi/bite/package.nix
> @@ -21,16 +21,18 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "WINSDK";
>      repo = "bite";
> -    rev = "V${finalAttrs.version}";
> -    hash = "sha256-gio4J+V8achSuR2vQa2dnvOR/u4Zbb5z0UE0xP0gGCU=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
