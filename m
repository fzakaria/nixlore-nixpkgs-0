From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Wed, 14 Jan 2026 09:42:26 +0000
Message-ID: <471712.rc2689703259@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2689251290@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2689251290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2689703259
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  verilator,
> +  yosys,
> +}:
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "librelane";
> +  version = "3.0.0.dev47-unstable-2026-01-12";
> +  rev = "b38f7d33a4fb9f5fb8b99715e9d6595c35df0d98";

What else?
```
    error: fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).
```
