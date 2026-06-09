From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Tue, 09 Jun 2026 23:38:13 +0000
Message-ID: <504873.rc3384508523@nixpkgs.nixlore.dev>
In-Reply-To: <504873.patch.af7dd49a512b@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.patch.af7dd49a512b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3384508523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/jai-jail.nix b/nixos/modules/programs/jai-jail.nix
> @@ -0,0 +1,45 @@
> [...]
> +  cfg = config.programs.jai-jail;
> +
> +in
> +{
> +  options.programs.jai-jail = {
> +    enable = lib.mkEnableOption "jai, a sandbox for AI agents";
> +
> +    package = lib.mkOption {

This should be using mkPackageOption
