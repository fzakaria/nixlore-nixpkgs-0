From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: init at 0.13.0
Date: Wed, 21 Jan 2026 10:10:28 +0000
Message-ID: <481313.rc2711871067@nixpkgs.nixlore.dev>
In-Reply-To: <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
References: <481313@nixpkgs.nixlore.dev> <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481313#discussion_r2711871067
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lance0";
> +    repo = "ttl";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-I43BxVf2PsGCFDy1WA9nOL0ZsJDuoPGnzZ1Awi35DBI=";
> +  };
> +
> +  cargoHash = "sha256-94fG+2MZlJVvXHSB23i46VNu5OmOqwqg5AEtpi4Ants=";

```suggestion
  cargoHash = "sha256-v32apMgNfa6pDA7uGuGE6dcxJYQDYMIZNcyqxo+nAi8=";
```
