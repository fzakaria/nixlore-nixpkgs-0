From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomlc17: init at 250712
Date: Fri, 08 Aug 2025 17:31:51 +0000
Message-ID: <432041.rc2263645139@nixpkgs.nixlore.dev>
In-Reply-To: <432041.patch.52f6dc3efc4c@nixpkgs.nixlore.dev>
References: <432041@nixpkgs.nixlore.dev> <432041.patch.52f6dc3efc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432041#discussion_r2263645139
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlc17/package.nix b/pkgs/by-name/to/tomlc17/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cktan";
> +    repo = "tomlc17";
> +    tag = "R${finalAttrs.version}";
> +    hash = "sha256-0if07Zj7Og+DBc/gxmAEHQh7QwAo8C/4S+x9IttEUjI=";
> +  };
> +
> +  dontConfigure = true;

there's no `configure` in the source, the phase will get skipped without an error anyway
```suggestion

```
