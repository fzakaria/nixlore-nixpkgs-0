From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dfu-programmer: 0.7.2 -> 1.1.0
Date: Sun, 04 Jan 2026 17:40:23 +0000
Message-ID: <476376.rc2659819356@nixpkgs.nixlore.dev>
In-Reply-To: <476376.patch.2772a883a964@nixpkgs.nixlore.dev>
References: <476376@nixpkgs.nixlore.dev> <476376.patch.2772a883a964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476376#discussion_r2659819356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfu-programmer/package.nix b/pkgs/by-name/df/dfu-programmer/package.nix
> @@ -1,29 +1,51 @@
> [...]
> -
> -  src = fetchurl {
> -    url = "mirror://sourceforge/dfu-programmer/${pname}-${version}.tar.gz";
> -    sha256 = "15gr99y1z9vbvhrkd25zqhnzhg6zjmaam3vfjzf2mazd39mx7d0x";
> +  src = fetchFromGitHub {
> +    owner = "dfu-programmer";
> +    repo = "dfu-programmer";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
