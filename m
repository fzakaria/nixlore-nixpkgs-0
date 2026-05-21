From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SML/NJ 2026.1
Date: Thu, 21 May 2026 20:26:36 +0000
Message-ID: <514732.rc3284120840@nixpkgs.nixlore.dev>
In-Reply-To: <514732.patch.cd720d421fbb@nixpkgs.nixlore.dev>
References: <514732@nixpkgs.nixlore.dev> <514732.patch.cd720d421fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514732#discussion_r3284120840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
> @@ -1,100 +1,86 @@
> [...]
> -      url = "${baseurl}/${name}";
> -      hash = hashes.${name};
> -    };
> +  version = "2026.1";
> +  src = fetchFromGitHub {
> +    owner = "smlnj";
> +    repo = "smlnj";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
