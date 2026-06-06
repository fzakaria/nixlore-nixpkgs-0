From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labgrid/exporter: init
Date: Sat, 06 Jun 2026 21:50:02 +0000
Message-ID: <528949.rc3368308398@nixpkgs.nixlore.dev>
In-Reply-To: <528949.patch.f557457883f6@nixpkgs.nixlore.dev>
References: <528949@nixpkgs.nixlore.dev> <528949.patch.f557457883f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528949#discussion_r3368308398
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/labgrid/exporter.nix b/nixos/modules/services/development/labgrid/exporter.nix
> @@ -0,0 +1,198 @@
> [...]
> +
> +  resourcesConfigFile = lib.generators.toYAML { } cfg.resources;
> +in
> +{
> +  meta = {
> +    maintainers = with lib.maintainers; [
> +      aiyion
> +      emantor

@Emantor I hope you're up for shared maintainership again?
