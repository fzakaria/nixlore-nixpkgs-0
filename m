From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reimplement systemd environment
Date: Wed, 01 Oct 2025 13:19:58 +0000
Message-ID: <447729.rc2394555881@nixpkgs.nixlore.dev>
In-Reply-To: <447729.patch.b936bc2e3bd3@nixpkgs.nixlore.dev>
References: <447729@nixpkgs.nixlore.dev> <447729.patch.b936bc2e3bd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447729#discussion_r2394555881
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -425,6 +425,12 @@ in
>        '';
>        type = lib.types.submodule {
>          freeformType = types.attrsOf unitOption;
> +        DefaultEnvironment = lib.mkOption {
> +          type = lib.types.separatedString " ";

Do we... like this?
