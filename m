From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Mon, 28 Jul 2025 20:05:28 +0000
Message-ID: <426692.rc2237755911@nixpkgs.nixlore.dev>
In-Reply-To: <426692.rc2229017890@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev> <426692.rc2229017890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#discussion_r2237755911
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -406,20 +407,16 @@ in
> [...]
> -      '';
> -    };
> -
> -    extraConfig = mkOption {
> -      default = "";
> -      type = types.lines;
> -      example = "DefaultLimitCORE=infinity";
> +    settings.Manager = mkOption {

Ah, yes. I forgot about that annoying detail.
