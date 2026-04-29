From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Wed, 29 Apr 2026 06:50:26 +0000
Message-ID: <512785.rc3159089660@nixpkgs.nixlore.dev>
In-Reply-To: <512785.rc3157674310@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.rc3157674310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r3159089660
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found/default.nix b/nixos/tests/command-not-found/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  name = "command-not-found";
> +
> +  nodes.machine =
> +    { lib, ... }:
> +    {
> +      programs.command-not-found = {
> +        dbPath = lib.mkForce ./fake-programs.db; # an empty file (that exists) to enable module

Thanks, I didn't know this.
