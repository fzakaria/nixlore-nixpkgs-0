From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktea: init at 0.8.0
Date: Tue, 04 Nov 2025 14:20:27 +0000
Message-ID: <458187.rc2490717289@nixpkgs.nixlore.dev>
In-Reply-To: <458187.patch.542db0c07da0@nixpkgs.nixlore.dev>
References: <458187@nixpkgs.nixlore.dev> <458187.patch.542db0c07da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458187#discussion_r2490717289
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktea/package.nix b/pkgs/by-name/kt/ktea/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +

```suggestion
```

This line shouldnt be here, no?
