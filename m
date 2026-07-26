From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maia3: init at 0.1.0-unstable-2026-05-25
Date: Sun, 26 Jul 2026 23:35:45 +0000
Message-ID: <545823.rc3653698126@nixpkgs.nixlore.dev>
In-Reply-To: <545823.patch.4326adcdcf0e@nixpkgs.nixlore.dev>
References: <545823@nixpkgs.nixlore.dev> <545823.patch.4326adcdcf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545823#discussion_r3653698126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maia3/default.nix b/pkgs/development/python-modules/maia3/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  numpy,
> +  chess,
> +  torch,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "maia3";
> +  version = "0.1.0";

```suggestion
  version = "0.1.0-unstable-2026-05-25";
```
