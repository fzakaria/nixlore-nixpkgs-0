From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Thu, 20 Nov 2025 12:29:02 +0000
Message-ID: <461021.rc2545866877@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.6a4665cac71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2545866877
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  responses,
> +  syrupy,
> +  toml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "langchain-classic";
> +  version = "1.0.0";


```suggestion
  version = "1.0.0-unstable-2025-11-11";
```

`src.rev` is from after the official 1.0.0 release on PyPI (unfortunately there are no tags on GitHub), so I guess `version` should reflect that.
