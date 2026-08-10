From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shdoc: init at 1.4
Date: Mon, 10 Aug 2026 20:14:24 +0000
Message-ID: <542050.rc3753017666@nixpkgs.nixlore.dev>
In-Reply-To: <542050.patch.dc3b0947a213@nixpkgs.nixlore.dev>
References: <542050@nixpkgs.nixlore.dev> <542050.patch.dc3b0947a213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542050#discussion_r3753017666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shdoc/package.nix b/pkgs/by-name/sh/shdoc/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "reconquest";
> +    repo = "shdoc";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jJSSN9rVKsYkqCABFdtW3W3hDNfivhR+Y6axjbexwds=";
> +  };
> +

```suggestion

  nativeBuildInputs = [ installShellFiles ];

```
