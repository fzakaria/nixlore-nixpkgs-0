From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cppheaderparser: migrate to pyproject
Date: Sun, 19 Jul 2026 11:27:18 +0000
Message-ID: <543210.rc3610457785@nixpkgs.nixlore.dev>
In-Reply-To: <543210.patch.5e2d6f7dc07e@nixpkgs.nixlore.dev>
References: <543210@nixpkgs.nixlore.dev> <543210.patch.5e2d6f7dc07e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543210#discussion_r3610457785
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cppheaderparser/default.nix b/pkgs/development/python-modules/cppheaderparser/default.nix
> @@ -3,19 +3,22 @@
> [...]
>      pname = "CppHeaderParser";
>      inherit version;
>      hash = "sha256-OCswQW2VsKXoUCshSBDcrCpWQykX4mUUR9Or4lPjzEI=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    propagatedBuildInputs = [ ply ];

```suggestion
  dependencies = [ ply ];
```
