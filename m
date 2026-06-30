From: "luytan" <luytan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 30 Jun 2026 20:38:31 +0000
Message-ID: <520557.rc3501700408@nixpkgs.nixlore.dev>
In-Reply-To: <520557.rc3488167189@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.rc3488167189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3501700408
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cardwire.nix b/nixos/tests/cardwire.nix
> @@ -0,0 +1,72 @@
> [...]
> +  name = "cardwire";
> +
> +  nodes.machine =
> +    { pkgs, lib, ... }:
> +    {
> +      services.cardwired = {
> +        enable = true;
> +        settings = {

the test will now use the default values
