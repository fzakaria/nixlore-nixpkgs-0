From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/facter: add initial commit
Date: Sat, 11 Oct 2025 03:46:07 +0000
Message-ID: <450303.rc2422450386@nixpkgs.nixlore.dev>
In-Reply-To: <450303.patch.b7f40d25ebe0@nixpkgs.nixlore.dev>
References: <450303@nixpkgs.nixlore.dev> <450303.patch.b7f40d25ebe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450303#discussion_r2422450386
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  config,
> +  ...
> +}:
> +{

Shouldn't `meta.maintainers` be set?
