From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agent-browser: 0.23.3 -> 0.25.4
Date: Fri, 10 Apr 2026 18:52:05 +0000
Message-ID: <508341.rc3066183604@nixpkgs.nixlore.dev>
In-Reply-To: <508341.patch.9fd47a593555@nixpkgs.nixlore.dev>
References: <508341@nixpkgs.nixlore.dev> <508341.patch.9fd47a593555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508341#discussion_r3066183604
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
> @@ -1,25 +1,92 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      nodejs
> +      pnpm
> +      pnpmConfigHook
> +    ];
> +
> +    __darwinAllowLocalNetworking = true;

Why do we need this for build the dashbord?
