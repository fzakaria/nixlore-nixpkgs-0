From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Thu, 16 Apr 2026 22:52:04 +0000
Message-ID: <504200.rc3096835758@nixpkgs.nixlore.dev>
In-Reply-To: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3096835758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,377 @@
> [...]
> +        SETTINGS_DATA_DIR = cfg.settings_sync.data_dir;
> +      })
> +      // (lib.attrsets.optionalAttrs cfg.extension_directory.enabled {
> +        EXTENSION_DIRECTORY_URL = cfg.extension_directory.url;
> +      });
> +    };
> +
> +    assertions = [

assertions usually go first in config.
