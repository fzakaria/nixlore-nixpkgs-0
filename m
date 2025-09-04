From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftool: init at 0.1.13; sftool-gui: init at 1.0.2
Date: Thu, 04 Sep 2025 07:50:22 +0000
Message-ID: <440026.rc2321166337@nixpkgs.nixlore.dev>
In-Reply-To: <440026.patch.19393acb7c4e@nixpkgs.nixlore.dev>
References: <440026@nixpkgs.nixlore.dev> <440026.patch.19393acb7c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440026#discussion_r2321166337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sftool-gui/package.nix b/pkgs/by-name/sf/sftool-gui/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  cargoHash = "sha256-XAU3ru+TxUo99OQwcXNLJ8gzBOZUkC8UCAApz7M/QTM=";
> +  cargoRoot = "src-tauri";
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    fetcherVersion = 1;
> +    inherit pname version src;
> +    hash = "sha256-n0gRm4xFA0iVUjo+5rIDZeyb2dh6xh4NY8gIDvU8Xjw=";

```suggestion
    hash = "";
```
get a new hash
