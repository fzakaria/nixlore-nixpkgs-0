From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengfw: remove
Date: Mon, 16 Mar 2026 03:29:01 +0000
Message-ID: <500273.rc2937963986@nixpkgs.nixlore.dev>
In-Reply-To: <500273.patch.9fc6d2173047@nixpkgs.nixlore.dev>
References: <500273@nixpkgs.nixlore.dev> <500273.patch.9fc6d2173047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500273#discussion_r2937963986
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opengfw.nix b/nixos/modules/services/networking/opengfw.nix
> @@ -1,414 +0,0 @@
> [...]
> -    types
> -    mkIf
> -    optionalString
> -    ;
> -  cfg = config.services.opengfw;
> -in
> -{
> -  options.services.opengfw = {

`lib.mkRemovedOptionModule`
