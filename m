From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle-lsp-plugin: init at 0.3.8
Date: Mon, 23 Mar 2026 06:24:38 +0000
Message-ID: <502397.rc2973116457@nixpkgs.nixlore.dev>
In-Reply-To: <502397.rc2973051504@nixpkgs.nixlore.dev>
References: <502397@nixpkgs.nixlore.dev> <502397.rc2973051504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502397#discussion_r2973116457
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/souffle-lsp-plugin/package.nix b/pkgs/by-name/so/souffle-lsp-plugin/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    repo = "souffle-lsp-plugin";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-tMdSGPr1IBXHT4U8HRE6WeZz8y3tPYyg26RAtrL/Nuo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gradle
> +    makeWrapper

What's the advantage of the binary wrapper?
