From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 13:27:12 +0000
Message-ID: <442910.rc2348997098@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.92e88666c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2348997098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/documentation.nix b/pkgs/servers/nextcloud/documentation.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sphinx
> +    sphinx-rtd-theme
> +    sphinx-rtd-dark-mode
> +    sphinx-copybutton
> +    sphinxcontrib-mermaid
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
