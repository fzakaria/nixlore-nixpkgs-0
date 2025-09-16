From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrasect: init at 2025-08-27
Date: Tue, 16 Sep 2025 07:41:32 +0000
Message-ID: <435093.rc2351266397@nixpkgs.nixlore.dev>
In-Reply-To: <435093.patch.6497c8c0a09a@nixpkgs.nixlore.dev>
References: <435093@nixpkgs.nixlore.dev> <435093.patch.6497c8c0a09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435093#discussion_r2351266397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrasect/package.nix b/pkgs/by-name/hy/hydrasect/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "hydrasect";
> +  version = "2025-08-27";

```suggestion
  version = "0.1.0-unstable-2025-08-27";
```
