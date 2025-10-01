From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deco: fix build
Date: Wed, 01 Oct 2025 08:00:01 +0000
Message-ID: <426954.rc2393764895@nixpkgs.nixlore.dev>
In-Reply-To: <426954.patch.14b42392542f@nixpkgs.nixlore.dev>
References: <426954@nixpkgs.nixlore.dev> <426954.patch.14b42392542f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426954#discussion_r2393764895
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deco/package.nix b/pkgs/by-name/de/deco/package.nix
> @@ -5,17 +5,18 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "deco";
> -  version = "unstable-2019-04-03";
> +  version = "unstable-2025-07-07";
>  
>    src = fetchFromGitHub {
> -    owner = "ebzzry";
> +    owner = "vedainc";

```suggestion
    owner = "vedatechnologiesinc";
```
