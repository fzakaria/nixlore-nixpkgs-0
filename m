From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: 2.1.0 -> 3.0.0
Date: Tue, 30 Jun 2026 13:08:18 +0000
Message-ID: <488515.rc3498945826@nixpkgs.nixlore.dev>
In-Reply-To: <488515.rc3498816942@nixpkgs.nixlore.dev>
References: <488515@nixpkgs.nixlore.dev> <488515.rc3498816942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488515#discussion_r3498945826
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -6,112 +6,281 @@
> [...]
> +      users.groups.harmonia = { };
> +
> +      services.harmonia.cache.settings = builtins.mapAttrs (_: v: lib.mkDefault v) (
> +        {
> +          bind = "[::]:5000";
> +          workers = 4;
> +          max_connection_rate = 256;
> +          priority = 50;

Sorry for that. There were a lot of changes between these two releases, and I leveraged the upstream NixOS module to help me updating.
Thanks for flagging.
