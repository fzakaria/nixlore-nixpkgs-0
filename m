From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:38:34 +0000
Message-ID: <429553.rc2242931738@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2242931738
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  name = "audit";
> +
> +  nodes = {
> +    machine =
> +      { pkgs, ... }:
> +      {
> +        environment.systemPackages = [ pkgs.audit ];

this isn't necessary, because we have https://github.com/NixOS/nixpkgs/blob/d5b740f5cf361be926f8f0b60eec6db277576ebd/nixos/modules/security/auditd.nix#L14
