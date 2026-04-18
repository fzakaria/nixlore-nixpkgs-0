From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oclgrind: init at 26.03.1
Date: Sat, 18 Apr 2026 15:59:49 +0000
Message-ID: <502477.rc3105438858@nixpkgs.nixlore.dev>
In-Reply-To: <502477.patch.ee43d802e86d@nixpkgs.nixlore.dev>
References: <502477@nixpkgs.nixlore.dev> <502477.patch.ee43d802e86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502477#discussion_r3105438858
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oclgrind/package.nix b/pkgs/by-name/oc/oclgrind/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  llvmPackages_22,
> +  readline,
> +  python3,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
update to use the [finalAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) (nit, feel free to disregard)
