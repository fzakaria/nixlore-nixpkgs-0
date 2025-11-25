From: "antonjah" <antonjah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssm: init at 1.0.1
Date: Tue, 25 Nov 2025 13:08:20 +0000
Message-ID: <464502.rc2559931919@nixpkgs.nixlore.dev>
In-Reply-To: <464502.rc2559874441@nixpkgs.nixlore.dev>
References: <464502@nixpkgs.nixlore.dev> <464502.rc2559874441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464502#discussion_r2559931919
X-GitHub-Login: antonjah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssm/package.nix b/pkgs/by-name/ss/ssm/package.nix
> @@ -0,0 +1,49 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

Makes sense. Thanks.
