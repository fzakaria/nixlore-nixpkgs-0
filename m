From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rayfish: init at 0.5.21
Date: Fri, 13 Nov 2026 16:32:16 +0000
Message-ID: <561773.rc4565935546@nixpkgs.nixlore.dev>
In-Reply-To: <561773.patch.b4b17d127a68@nixpkgs.nixlore.dev>
References: <561773@nixpkgs.nixlore.dev> <561773.patch.b4b17d127a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561773#discussion_r4565935546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rayfish/package.nix b/pkgs/by-name/ra/rayfish/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  cargoHash = "sha256-bDvzmjBUhCDWj0eZ0trTUF9GSh6CVeLthn5/7nIXZCM=";
> +
> +  __structuredAttrs = true;
> +  __darwinAllowLocalNetworking = true;
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  # 20261001: minimal profile for darwin to run tests

```suggestion
  # minimal profile for darwin to run tests
```
we do not write the date in the beginning of comments
