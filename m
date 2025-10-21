From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: added wiki link for no VM network access
Date: Tue, 21 Oct 2025 09:27:15 +0000
Message-ID: <453893.rc2447470220@nixpkgs.nixlore.dev>
In-Reply-To: <453893.patch.e078dbbddb7d@nixpkgs.nixlore.dev>
References: <453893@nixpkgs.nixlore.dev> <453893.patch.e078dbbddb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453893#discussion_r2447470220
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -67,6 +67,9 @@ in
>          There are other programs that use iptables internally too, such as
>          libvirt. For information on how the two firewalls interact, see
>          <https://wiki.nftables.org/wiki-nftables/index.php/Troubleshooting#Question_4._How_do_nftables_and_iptables_interact_when_used_on_the_same_system.3F>.
> +
> +        Some network configurations may prevent VMs having network access, see

```suggestion
        Some network configurations may prevent VMs from having network access, see
```
