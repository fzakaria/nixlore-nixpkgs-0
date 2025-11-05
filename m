From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microhs: init at 0.14.21.0
Date: Wed, 05 Nov 2025 18:49:57 +0000
Message-ID: <458599.rc2495729689@nixpkgs.nixlore.dev>
In-Reply-To: <458599.rc2495669514@nixpkgs.nixlore.dev>
References: <458599@nixpkgs.nixlore.dev> <458599.rc2495669514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458599#discussion_r2495729689
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  callPackage,
> +  stdenv,
> +  fetchFromGitHub,
> +  lib,
> +  microhs,

Thanks, I missed that. I've removed it now
