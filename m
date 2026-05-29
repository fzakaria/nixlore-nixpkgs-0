From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dtk: init at 0-unstable-2020-05-28
Date: Fri, 29 May 2026 20:47:56 +0000
Message-ID: <490598.rc3326846199@nixpkgs.nixlore.dev>
In-Reply-To: <490598.patch.3603f124fcd0@nixpkgs.nixlore.dev>
References: <490598@nixpkgs.nixlore.dev> <490598.patch.3603f124fcd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490598#discussion_r3326846199
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtk/package.nix b/pkgs/by-name/dt/dtk/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fetchFromGitHub,
> +  makeWrapper,
> +  perl,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "dtk";
> +  version = "0-unstable-2020-05-28";
> +

```suggestion
  __structuredAttrs = true;

```
