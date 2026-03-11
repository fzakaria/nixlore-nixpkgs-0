From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turingdb: init at 1.22
Date: Wed, 11 Mar 2026 13:36:23 +0000
Message-ID: <498707.rc2918421247@nixpkgs.nixlore.dev>
In-Reply-To: <498707.patch.4827df618d29@nixpkgs.nixlore.dev>
References: <498707@nixpkgs.nixlore.dev> <498707.patch.4827df618d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498707#discussion_r2918421247
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minio-cpp/package.nix b/pkgs/by-name/mi/minio-cpp/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "minio-cpp";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "minio";
> +    repo = "minio-cpp";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
