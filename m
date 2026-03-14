From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Sat, 14 Mar 2026 16:57:18 +0000
Message-ID: <481473.rc2935525241@nixpkgs.nixlore.dev>
In-Reply-To: <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
References: <481473@nixpkgs.nixlore.dev> <481473.patch.65c1c008f252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473#discussion_r2935525241
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -51,6 +51,70 @@ let
> [...]
> +    in
> +    lib.all lib.id match;
> +
> +  # Checks if the interface `iface` is that of the `gateway`
> +  #
> +  # Note: this is used to check whether networking.defaultGateway relies on
> +  # the given interface, either explicitely, via the `interface` (optional),
> +  # or implicitely, by using an address in a subnet of this interface.

```suggestion
  # or implicitly, by using an address in a subnet of this interface.
```
