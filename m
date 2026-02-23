From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Mon, 23 Feb 2026 15:05:37 +0000
Message-ID: <493244.rc2841367407@nixpkgs.nixlore.dev>
In-Reply-To: <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev> <493244.patch.40b42e9f70f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#discussion_r2841367407
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -191,6 +189,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> 
>  - `services.openssh` now supports generating host SSH keys by setting `services.openssh.generateHostKeys = true` while leaving `services.openssh.enable` disabled.  This is particularly useful for systems that have no need of an SSH daemon but want SSH host keys for other purposes such as using agenix or sops-nix.
> 
> +- IPVLAN interfaces can now be configured through the networking.ipvlans option in the networking module.

```suggestion
- IPVLAN interfaces can now be configured through the `networking.ipvlans` option in the networking module.
```
