From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnparser: init at 1.14.2
Date: Sun, 05 Apr 2026 19:18:25 +0000
Message-ID: <506869.rc3037246967@nixpkgs.nixlore.dev>
In-Reply-To: <506869.patch.5e9b494b809c@nixpkgs.nixlore.dev>
References: <506869@nixpkgs.nixlore.dev> <506869.patch.5e9b494b809c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506869#discussion_r3037246967
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnparser/package.nix b/pkgs/by-name/gn/gnparser/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,

obviously missing 
```suggestion
  fetchFromGitHub,
  installShellFiles,
```
make sure to test things locally before pushing
