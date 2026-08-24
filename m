From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kvrocks: add automatic backup support
Date: Mon, 24 Aug 2026 16:17:08 +0000
Message-ID: <553311.rc3845336403@nixpkgs.nixlore.dev>
In-Reply-To: <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
References: <553311@nixpkgs.nixlore.dev> <553311.patch.254b408e1112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553311#discussion_r3845336403
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kvrocks-backup.nix b/nixos/tests/kvrocks-backup.nix
> @@ -0,0 +1,87 @@
> +{ lib, pkgs, ... }:
> +
> +{
> +  name = "kvrocks-backup";
> +  meta.maintainers = with lib.maintainers; [ xyenon ];
> +
> +  nodes.machine = {

You could consider making this into an nspawn-based test to speed it up a bit


```suggestion
  containers.machine = {
```
