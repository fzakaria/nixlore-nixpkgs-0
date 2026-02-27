From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: add nixos test
Date: Fri, 27 Feb 2026 06:41:13 +0000
Message-ID: <494608.rc2862808226@nixpkgs.nixlore.dev>
In-Reply-To: <494608.patch.093d78df58f5@nixpkgs.nixlore.dev>
References: <494608@nixpkgs.nixlore.dev> <494608.patch.093d78df58f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494608#discussion_r2862808226
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/repath-studio.nix b/nixos/tests/repath-studio.nix
> @@ -0,0 +1,64 @@
> +{
> +  pkgs,
> +  ...
> +}:
> +
> +{
> +  name = "Repath Studio";
> +

Please consider adding meta.maintainers here.
