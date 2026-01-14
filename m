From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Wed, 14 Jan 2026 17:38:45 +0000
Message-ID: <480095.rc2691411190@nixpkgs.nixlore.dev>
In-Reply-To: <480095.patch.cc4e0f0649ac@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.patch.cc4e0f0649ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2691411190
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shoko.nix b/nixos/tests/shoko.nix
> @@ -1,19 +1,50 @@
> [...]
> +    { pkgs, lib, ... }:
> +
> +    {
> +      name = "Shoko with plugins";
> +
> +      nodes.machine = {
> +        services.shoko.enable = true;
> +        services.shoko.plugins = [ pkgs.luarenamer ];

Not repeating keys is generally the preferred style I believe.
