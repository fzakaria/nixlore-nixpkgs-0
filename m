From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon-firewall: Add a module to firewall FODs
Date: Wed, 10 Dec 2025 17:06:26 +0000
Message-ID: <464613.rc2607504500@nixpkgs.nixlore.dev>
In-Reply-To: <464613.patch.7ea17890e596@nixpkgs.nixlore.dev>
References: <464613@nixpkgs.nixlore.dev> <464613.patch.7ea17890e596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464613#discussion_r2607504500
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nix-daemon-firewall.nix b/nixos/modules/services/system/nix-daemon-firewall.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +in
> +{
> +  options.nix.firewall = {
> +    enable = lib.mkEnableOption "firewalling for outgoing traffic of the nix daemon";
> +
> +    allowLoopback = lib.mkOption {
> +      description = "Whether not not to allow traffic on the loopback interface. Traffic is still subject to protocol/port rules";

```suggestion
      description = "Whether to allow traffic on the loopback interface. Traffic is still subject to protocol/port rules";
```
