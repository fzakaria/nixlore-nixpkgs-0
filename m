From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Tue, 23 Apr 2024 09:22:47 +0000
Message-ID: <306159.rc1575937224@nixpkgs.nixlore.dev>
In-Reply-To: <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.patch.de952769e4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1575937224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +        owner = "waycrate";
> +        repo = "swhkd";
> +        # build from master, since the 1.2.1 makefile is unsutible for packaging
> +        rev = "f8519a54900d72492a6c036b32e472c108d44dbf";
> +        hash = "sha256-zyGyZOG8gAtsRkzSRH1M777fPv1wudbVsBrSTJ5CBnY=";
> +      };

```suggestion
      owner = "waycrate";
      repo = "swhkd";
      # build from master, since the 1.2.1 makefile is unsutible for packaging
      rev = "f8519a54900d72492a6c036b32e472c108d44dbf";
      hash = "sha256-zyGyZOG8gAtsRkzSRH1M777fPv1wudbVsBrSTJ5CBnY=";
    };
```
