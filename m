From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rido: init at 0.6.0
Date: Thu, 18 Sep 2025 04:31:06 +0000
Message-ID: <443904.rc2357481590@nixpkgs.nixlore.dev>
In-Reply-To: <443904.patch.a4fb4d0ae9f8@nixpkgs.nixlore.dev>
References: <443904@nixpkgs.nixlore.dev> <443904.patch.a4fb4d0ae9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443904#discussion_r2357481590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rido/package.nix b/pkgs/by-name/ri/rido/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  openssl,
> +  pkg-config,
> +}:
> +rustPlatform.buildRustPackage {
> +  pname = "rido";
> +  version = "0.6.0";

```suggestion
  version = "0.6.0-unstable-2025-09-13";
```
