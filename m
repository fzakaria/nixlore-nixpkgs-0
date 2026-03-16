From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] better-screenshots: init at 0.1.3
Date: Mon, 16 Mar 2026 23:19:01 +0000
Message-ID: <497659.rc2943518453@nixpkgs.nixlore.dev>
In-Reply-To: <497659.patch.f194eab6379e@nixpkgs.nixlore.dev>
References: <497659@nixpkgs.nixlore.dev> <497659.patch.f194eab6379e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497659#discussion_r2943518453
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-screenshots/package.nix b/pkgs/by-name/be/better-screenshots/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dependencies = [
> +    python3Packages.setuptools
> +    python3Packages.click
> +    python3Packages.pillow
> +    python3Packages.toml
> +    python3Packages.pyyaml
> +    python3Packages.requests
> +  ];

```suggestion
  build-system = with python3Packages; [ setuptools ];

  dependencies = with python3Packages; [
    click
    pillow
    toml
    pyyaml
    requests
  ];
```
