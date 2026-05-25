From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.vilfo-api-client: migrate to pyproject
Date: Mon, 25 May 2026 20:02:48 +0000
Message-ID: <524168.rc3299776161@nixpkgs.nixlore.dev>
In-Reply-To: <524168.patch.67c5d9ba351f@nixpkgs.nixlore.dev>
References: <524168@nixpkgs.nixlore.dev> <524168.patch.67c5d9ba351f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524168#discussion_r3299776161
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vilfo-api-client/default.nix b/pkgs/development/python-modules/vilfo-api-client/default.nix
> @@ -8,28 +8,31 @@
> [...]
>      hash = "sha256-ZlmriBd+M+54ux/UNYa355mkz808/NxSz7IzmWouA0c=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    postPatch = ''
>      substituteInPlace setup.cfg \
>        --replace "get-mac" "getmac"

```suggestion
      --replace-fail "get-mac" "getmac"
```
