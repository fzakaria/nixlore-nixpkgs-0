From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diod: 1.0.24 -> 1.1.0
Date: Wed, 10 Dec 2025 02:18:09 +0000
Message-ID: <469384.rc2604951908@nixpkgs.nixlore.dev>
In-Reply-To: <469384.patch.46114dbb0641@nixpkgs.nixlore.dev>
References: <469384@nixpkgs.nixlore.dev> <469384.patch.46114dbb0641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469384#discussion_r2604951908
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/diod/default.nix b/pkgs/servers/diod/default.nix
> @@ -11,18 +13,25 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/chaos/diod/releases/download/${version}/${pname}-${version}.tar.gz";
> -    sha256 = "17wckwfsqj61yixz53nwkc35z66arb1x3napahpi64m7q68jn7gl";
> +  src = fetchFromGitHub {
> +    owner = "chaos";
> +    repo = "diod";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
