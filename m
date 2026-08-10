From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Mon, 10 Aug 2026 19:49:58 +0000
Message-ID: <546715.rc3752849762@nixpkgs.nixlore.dev>
In-Reply-To: <546715.patch.3df19157183f@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.patch.3df19157183f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r3752849762
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mybuild/default.nix b/pkgs/development/ocaml-modules/mybuild/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +buildDunePackage rec {
> +  pname = "mybuild";
> +  version = "7";
> +
> +  src = fetchFromGitHub {
> +    owner = "ygrek";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
