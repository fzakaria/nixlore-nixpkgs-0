From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Fri, 08 Aug 2025 18:50:37 +0000
Message-ID: <425872.rc2263781165@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.247baec32e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2263781165
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/booklore/package.nix b/pkgs/by-name/bo/booklore/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +}:
> +let
> +  version = "0.34.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "adityachandelgit";
> +    repo = "BookLore";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
for a tag use tag
