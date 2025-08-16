From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-plumbing: init at 0.0.3
Date: Sat, 16 Aug 2025 10:42:51 +0000
Message-ID: <434177.rc2280352094@nixpkgs.nixlore.dev>
In-Reply-To: <434177.patch.a8084dbe0233@nixpkgs.nixlore.dev>
References: <434177@nixpkgs.nixlore.dev> <434177.patch.a8084dbe0233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434177#discussion_r2280352094
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-plumbing/package.nix b/pkgs/by-name/ca/cargo-plumbing/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  openssl,
> +  pkg-config,
> +  rustPlatform,

```suggestion
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  openssl,
  nix-update-script,
```

Cleanup
