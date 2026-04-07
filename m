From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 07 Apr 2026 17:40:44 +0000
Message-ID: <494870.rc3046838242@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040562567@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040562567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3046838242
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
> @@ -0,0 +1,256 @@
> [...]
> +            };
> +
> +            compression = lib.mkOption {
> +              type = with lib.types; nullOr str;
> +              default = null;
> +              description = ''
> +                Compression algorithm for snapshots.
> +                Run `kopia policy set --help` for the list of supported algorithms.

It is just too tired to enumerate it; I enumerate it now. :)
