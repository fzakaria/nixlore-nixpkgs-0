From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 11:09:06 +0000
Message-ID: <515904.rc3178014659@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177398114@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177398114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3178014659
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +
> +  meta.maintainers = with lib.maintainers; [ deade1e ];
> +
> +  options = {
> +
> +    networking.tor = {
> +
> +      VirtualAddrNetworkIPv4 = lib.mkOption {

I left it this way to offer continuity over the `services.tor.settings` options
