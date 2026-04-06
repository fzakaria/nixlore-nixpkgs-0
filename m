From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 06 Apr 2026 12:37:16 +0000
Message-ID: <506976.rc3039470129@nixpkgs.nixlore.dev>
In-Reply-To: <506976@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r3039470129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gradient/cli.nix b/pkgs/development/tools/continuous-integration/gradient/cli.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    git
> +    nix
> +    nixVersions.latest
> +    openssl
> +    pkg-config

```suggestion
```
already in nativeBuildInputs
