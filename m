From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: init at 1.0.0-beta.18
Date: Mon, 19 Oct 2026 17:32:45 +0000
Message-ID: <569193.rc4316839311@nixpkgs.nixlore.dev>
In-Reply-To: <569193.patch.dd23b92c6c38@nixpkgs.nixlore.dev>
References: <569193@nixpkgs.nixlore.dev> <569193.patch.dd23b92c6c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569193#discussion_r4316839311
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  callPackage,
> +  fetchPnpmDeps,
> +  pnpmConfigHook,
> +  pnpm_12,
> +  nodejs,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
