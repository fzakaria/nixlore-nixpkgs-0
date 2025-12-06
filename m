From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add dbus support
Date: Sat, 06 Dec 2025 21:08:17 +0000
Message-ID: <452735.rc2595461240@nixpkgs.nixlore.dev>
In-Reply-To: <452735.r3548289013@nixpkgs.nixlore.dev>
References: <452735@nixpkgs.nixlore.dev> <452735.r3548289013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452735#discussion_r2595461240
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -22,4 +22,4 @@
> 
> -- Create the first release note entry in this section!
> +- Libvirt gains support for D-Bus via libvirt-dbus. Available as [virtualisation.libvirtd.dbus.enable](#opt-virtualisation.libvirtd.dbus.enable).

```suggestion
- `virtualisation.libvirtd` gained support for D-Bus via libvirt-dbus. Available as [virtualisation.libvirtd.dbus.enable](#opt-virtualisation.libvirtd.dbus.enable).
```
I'm also not sure whether this is significant enough to warrant a release note, but I guess it doesn't hurt. If anything though, I feel like this could even be eligible to backport since it only adds functionality and is a pretty minor change.
