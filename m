From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: init at 0.13.0
Date: Wed, 21 Jan 2026 10:09:26 +0000
Message-ID: <481313.rc2711867210@nixpkgs.nixlore.dev>
In-Reply-To: <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
References: <481313@nixpkgs.nixlore.dev> <481313.patch.d3be39d92c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481313#discussion_r2711867210
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttl/package.nix b/pkgs/by-name/tt/ttl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installShellFiles,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ttl";
> +  version = "0.12.6";

```suggestion
  version = "0.12.8";
```
