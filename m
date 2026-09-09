From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird-relay: init module
Date: Wed, 09 Sep 2026 10:27:03 +0000
Message-ID: <559588.rc3967308883@nixpkgs.nixlore.dev>
In-Reply-To: <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
References: <559588@nixpkgs.nixlore.dev> <559588.patch.c3472d08f978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559588#discussion_r3967308883
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netbird-relay.nix b/nixos/tests/netbird-relay.nix
> @@ -0,0 +1,46 @@
> +{ pkgs, lib, ... }:
> +{
> +  name = "netbird-relay";
> +
> +  meta.maintainers = with pkgs.lib.maintainers; [
> +    woile

```suggestion
  meta.maintainers = [
     pkgs.lib.maintainers.woile
```
