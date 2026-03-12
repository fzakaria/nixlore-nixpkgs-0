From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] surfshark: init
Date: Thu, 12 Mar 2026 00:28:55 +0000
Message-ID: <498676.rc2921641734@nixpkgs.nixlore.dev>
In-Reply-To: <498676.patch.f6d3bf38dd7a@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev> <498676.patch.f6d3bf38dd7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676#discussion_r2921641734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/surfshark.nix b/nixos/modules/services/networking/surfshark.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # Install the systemd units shipped inside the package
> +    systemd.packages = [ cfg.package ];
> +
> +    # surfsharkd2 — system daemon (manages VPN tunnels via openvpn/wireguard)

```suggestion
```
