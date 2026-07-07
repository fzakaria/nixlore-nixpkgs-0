From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Tue, 07 Jul 2026 21:17:03 +0000
Message-ID: <527821.rc3539733208@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435634365@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435634365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3539733208
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
> @@ -0,0 +1,89 @@
> [...]
> +#
> +# SPDX-License-Identifier: MIT
> +{ lib, ... }:
> +{
> +  name = "iocaine";
> +  meta.maintainers = with lib.maintainers; [ poz ];
> +
> +  nodes = {

The length limitation is going away in #539117
