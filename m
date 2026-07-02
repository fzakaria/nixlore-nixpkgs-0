From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.9.2 -> 2.10.0, update source
Date: Thu, 02 Jul 2026 13:52:27 +0000
Message-ID: <537648.rc3513574075@nixpkgs.nixlore.dev>
In-Reply-To: <537648.patch.489562d3b1e8@nixpkgs.nixlore.dev>
References: <537648@nixpkgs.nixlore.dev> <537648.patch.489562d3b1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537648#discussion_r3513574075
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
> @@ -1,27 +1,32 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://dev.yorhel.nl/download/ncdu-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-6RE1KBy2ZWnyykwLrCdyRpkeflJSTAyoy6PeXI6Bzsk=";
> +  src = fetchFromGitHub {
> +    owner = "BratishkaErik";
> +    repo = "ncdu";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
