From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpflinter: init at v0.1.5
Date: Sat, 27 Dec 2025 17:52:14 +0000
Message-ID: <474393.rc2649251703@nixpkgs.nixlore.dev>
In-Reply-To: <474393.patch.9cd450cb98c5@nixpkgs.nixlore.dev>
References: <474393@nixpkgs.nixlore.dev> <474393.patch.9cd450cb98c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474393#discussion_r2649251703
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpflinter/package.nix b/pkgs/by-name/bp/bpflinter/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "d-e-s-o";
> +    repo = "bpflint";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-9UC13hHfOm9/bZv0eLTLO1ncf97ST9EUSNqmN12JJ1Q=";
> +  };
> +
> +  doCheck = true;

```suggestion
```
should be default
