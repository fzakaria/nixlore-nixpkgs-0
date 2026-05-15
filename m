From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blazingjj: init at 0.8.0
Date: Fri, 15 May 2026 20:13:30 +0000
Message-ID: <520367.rc3250747219@nixpkgs.nixlore.dev>
In-Reply-To: <520367.patch.3dcfb6acc6c7@nixpkgs.nixlore.dev>
References: <520367@nixpkgs.nixlore.dev> <520367.patch.3dcfb6acc6c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520367#discussion_r3250747219
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blazingjj/package.nix b/pkgs/by-name/bl/blazingjj/package.nix
> @@ -0,0 +1,50 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
