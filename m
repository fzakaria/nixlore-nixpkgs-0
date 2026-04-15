From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disorderfs: 0.5.11 -> 0.6.2
Date: Wed, 15 Apr 2026 12:31:43 +0000
Message-ID: <510250.rc3086432389@nixpkgs.nixlore.dev>
In-Reply-To: <510250.patch.f6d9dae1def1@nixpkgs.nixlore.dev>
References: <510250@nixpkgs.nixlore.dev> <510250.patch.f6d9dae1def1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510250#discussion_r3086432389
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disorderfs/package.nix b/pkgs/by-name/di/disorderfs/package.nix
> @@ -1,20 +1,23 @@
> [...]
> -  src = fetchurl {
> -    url = "http://http.debian.net/debian/pool/main/d/disorderfs/disorderfs_${finalAttrs.version}.orig.tar.bz2";
> -    sha256 = "sha256-KqAMKVUykCgVdNyjacZjpVXqVdeob76v0iOuSd4TNIY=";
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "reproducible-builds";
> +    repo = "disorderfs";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
