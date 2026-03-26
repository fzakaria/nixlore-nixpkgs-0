From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle-lsp-plugin: init at 0.3.8
Date: Thu, 26 Mar 2026 04:55:12 +0000
Message-ID: <502397.rc2992463608@nixpkgs.nixlore.dev>
In-Reply-To: <502397.patch.a51b7a398aed@nixpkgs.nixlore.dev>
References: <502397@nixpkgs.nixlore.dev> <502397.patch.a51b7a398aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502397#discussion_r2992463608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/souffle-lsp-plugin/package.nix b/pkgs/by-name/so/souffle-lsp-plugin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "jdaridis";
> +    repo = "souffle-lsp-plugin";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-tMdSGPr1IBXHT4U8HRE6WeZz8y3tPYyg26RAtrL/Nuo=";
> +  };
> +

```suggestion

  strictDeps = true;

```
