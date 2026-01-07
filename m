From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Wed, 07 Jan 2026 19:27:28 +0000
Message-ID: <472113.rc2669804076@nixpkgs.nixlore.dev>
In-Reply-To: <472113.patch.caa2ddf53de9@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.patch.caa2ddf53de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2669804076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tribler.nix b/nixos/modules/services/web-apps/tribler.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +      dataDir = mkOption {
> +        description = ''
> +          Tribler's internal data storage, must be an absolute path that
> +          already exists if set. The download location is set in the tribler web-gui's Settings.
> +        '';
> +        default = "/var/lib/tribler";
> +        example = "/home/myuser/.local/share/tribler";

IMO I think this is a bad example as that usually will not work
