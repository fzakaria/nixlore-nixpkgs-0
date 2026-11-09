From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Mon, 09 Nov 2026 08:34:33 +0000
Message-ID: <568938.rc4510808021@nixpkgs.nixlore.dev>
In-Reply-To: <568938.rc4510583859@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.rc4510583859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4510808021
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/liberaforms/default.nix b/nixos/tests/liberaforms/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  name = "liberaforms";
> +  meta.maintainers = lib.teams.ngi.members;
> +
> +  nodes = {
> +    machine =
> +      { pkgs, ... }:
> +      {
> +        imports = [ ./example.nix ];

I don't think it's that necessary, one more file for nix to parse. I'd understand if it was more than one example then it makes sense to split up.
