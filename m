From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] codelite: init at 18.5.0
Date: Mon, 05 Oct 2026 21:53:54 +0000
Message-ID: <570622.rc4189237888@nixpkgs.nixlore.dev>
In-Reply-To: <570622.r5421045985@nixpkgs.nixlore.dev>
References: <570622@nixpkgs.nixlore.dev> <570622.r5421045985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570622#discussion_r4189237888
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codelite/package.nix b/pkgs/by-name/co/codelite/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  enableSFTP ? true,
> +  enableLLDB ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "codelite";
> +  version = "18.5.0";
> +

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
We try to add these to all new packages.  This might be part of the reason why the CI checks are failing.
