From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igprof: 5.9.18 -> 6.0.0
Date: Thu, 23 Jul 2026 12:00:41 +0000
Message-ID: <544783.rc3637906311@nixpkgs.nixlore.dev>
In-Reply-To: <544783.patch.93cc79ba2ea8@nixpkgs.nixlore.dev>
References: <544783@nixpkgs.nixlore.dev> <544783.patch.93cc79ba2ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544783#discussion_r3637906311
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igprof/package.nix b/pkgs/by-name/ig/igprof/package.nix
> @@ -4,32 +4,25 @@
> [...]
>    pname = "igprof";
>  
>    src = fetchFromGitHub {
>      owner = "igprof";
>      repo = "igprof";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-UTrAaH8C79km78Z/7NxvQ6dnl4u4Ki80nORf4bsoSNw=";
> +    sha256 = "sha256-RIDnilCoYlq0D9CBJKMX1zg1DBQ4RPcOlfGcZ2xosUo=";

Nit:
```suggestion
    hash = "sha256-RIDnilCoYlq0D9CBJKMX1zg1DBQ4RPcOlfGcZ2xosUo=";
```
