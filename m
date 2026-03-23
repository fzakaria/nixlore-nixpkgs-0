From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: fix numpy/scipy scalar conversion issues
Date: Mon, 23 Mar 2026 11:44:54 +0000
Message-ID: <502520.rc2974527776@nixpkgs.nixlore.dev>
In-Reply-To: <502520.patch.890c689ae68e@nixpkgs.nixlore.dev>
References: <502520@nixpkgs.nixlore.dev> <502520.patch.890c689ae68e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502520#discussion_r2974527776
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -24,14 +25,15 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "pyscf";
>      repo = "pyscf";
> -    tag = "v${version}";
> -    hash = "sha256-voiXNoJ7lHQeqroOs9AxqX55NDEhHVNMLeB+XzJgBQM=";
> +    #tag = "v${version}";
> +    rev = "e8642fb7220248bd750c34ef6adf88a9744977ee";
> +    hash = "sha256-RVv5vTmTtHDAbgOXHW1DUzYVsf+NvrYh9++WfNGJ07k=";

```suggestion
    rev = "e8642fb7220248bd750c34ef6adf88a9744977ee";
    hash = "sha256-RVv5vTmTtHDAbgOXHW1DUzYVsf+NvrYh9++WfNGJ07k=";
```
