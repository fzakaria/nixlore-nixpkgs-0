From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 11 Aug 2025 09:27:18 +0000
Message-ID: <432529.rc2266137180@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2265436896@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2265436896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2266137180
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/fileBackup.nix b/nixos/modules/contracts/fileBackup.nix
> @@ -0,0 +1,212 @@
> [...]
> +let
> +  inherit (lib) mkOption;
> +  inherit (lib.types) str path nonEmptyListOf listOf submodule;
> +in
> +{
> +  contracts.fileBackup = {
> +    meta = {
> +      maitainers = [ lib.maintainers.ibizaman ];

Most GitHub action fail because the flake can't be evaluated. Maybe it would appear as an error if they worked?
