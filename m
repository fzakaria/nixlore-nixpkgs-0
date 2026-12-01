From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] w3m: use /etc as the sysconfdir; nixos/w3m: init
Date: Tue, 01 Dec 2026 14:46:20 +0000
Message-ID: <595488.rc4755893755@nixpkgs.nixlore.dev>
In-Reply-To: <595488.rc4752126643@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev> <595488.rc4752126643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488#discussion_r4755893755
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/w3m.nix b/nixos/modules/programs/w3m.nix
> @@ -0,0 +1,54 @@
> [...]
> +  lib,
> +  ...
> +}:
> +
> +let
> +  cfg = config.programs.w3m;
> +
> +  settingsFormat = lib.generators.keyValue {

I would have used `diff` to see the exact results, but I suppose the guards against any key-order issues
