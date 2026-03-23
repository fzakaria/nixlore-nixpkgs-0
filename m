From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:34:22 +0000
Message-ID: <502210.rc2973342002@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.5b65ec4c62d8@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.5b65ec4c62d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973342002
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
> @@ -21,6 +21,8 @@ let
>      options = {
>        "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
>        "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
> +      "<imports = [ pkgs.stirling-pdf.services.default ]>" =

will conflict with every new pr adding a modular service.
