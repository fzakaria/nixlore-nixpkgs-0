From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box-cli: init at 0.1.112
Date: Sat, 27 Jun 2026 13:55:04 +0000
Message-ID: <535650.rc3486140721@nixpkgs.nixlore.dev>
In-Reply-To: <535650.patch.9f7747b8ee02@nixpkgs.nixlore.dev>
References: <535650@nixpkgs.nixlore.dev> <535650.patch.9f7747b8ee02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535650#discussion_r3486140721
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/box-cli/sources.nix b/pkgs/by-name/bo/box-cli/sources.nix
> @@ -0,0 +1,27 @@
> +# NOTE:
> +# To update: run `nix-prefetch-url` for each platform URL and convert to SRI hash.
> +# Release page: https://github.com/ariana-dot-dev/agent-server/releases
> +# Last updated: 2026-06-26

Can we use an update script for this instead? That way, we could have automatic updates by @r-ryantm.
