From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Wed, 22 Jul 2026 16:59:19 +0000
Message-ID: <542689.rc3632185867@nixpkgs.nixlore.dev>
In-Reply-To: <542689.patch.4fe22fdbf28e@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev> <542689.patch.4fe22fdbf28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#discussion_r3632185867
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
> @@ -1,48 +1,54 @@
> [...]
> +
> +  pname = "nimble";
> +  version = "0.24.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "nim-lang";
> +    repo = "nimble";
> +    rev = "v${finalAttrs.version}";

minor point
```suggestion
    tag = "v${finalAttrs.version}";
```
