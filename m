From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 16:12:16 +0000
Message-ID: <429553.rc2243197807@nixpkgs.nixlore.dev>
In-Reply-To: <429553.rc2243161493@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.rc2243161493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2243197807
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nodes = {
> +    machine =
> +      { lib, pkgs, ... }:
> +      {
> +        security.audit = {
> +          enable = true;
> +          rules = [
> +            "-a always,exit -F exe=${lib.getExe pkgs.hello} -k nixos-test"

I left the arch out because it sees superfluous. If you want it back, just tell me (and maybe why, so I learn something new :D).
