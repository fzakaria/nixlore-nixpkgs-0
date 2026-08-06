From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strictdoc: 0.22.0 -> 0.27.1
Date: Thu, 06 Aug 2026 14:17:23 +0000
Message-ID: <549877.rc3729556783@nixpkgs.nixlore.dev>
In-Reply-To: <549877.patch.f4dff2de6b42@nixpkgs.nixlore.dev>
References: <549877@nixpkgs.nixlore.dev> <549877.patch.f4dff2de6b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549877#discussion_r3729556783
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
> @@ -48,10 +48,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      textx
>      toml
>      tree-sitter
> +    tree-sitter-grammars.tree-sitter-c
> +    tree-sitter-grammars.tree-sitter-cpp

```suggestion  
```
same line as below
