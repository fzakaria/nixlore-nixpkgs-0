From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasd: reinit at 2.0.0
Date: Mon, 24 Aug 2026 13:30:56 +0000
Message-ID: <555799.rc3843909941@nixpkgs.nixlore.dev>
In-Reply-To: <555799.patch.ccdf2c0f9133@nixpkgs.nixlore.dev>
References: <555799@nixpkgs.nixlore.dev> <555799.patch.ccdf2c0f9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555799#discussion_r3843909941
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasd/package.nix b/pkgs/by-name/fa/fasd/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "fasd";
> +  version = "2.0.0";
> +

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
Another "modern" Nixpkgs convention.
