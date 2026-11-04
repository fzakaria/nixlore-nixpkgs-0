From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.defeatbeta-api: init at 0.0.63
Date: Wed, 04 Nov 2026 14:04:49 +0000
Message-ID: <582902.rc4468502265@nixpkgs.nixlore.dev>
In-Reply-To: <582902.patch.3cecb3db2448@nixpkgs.nixlore.dev>
References: <582902@nixpkgs.nixlore.dev> <582902.patch.3cecb3db2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582902#discussion_r4468502265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/defeatbeta-api/default.nix b/pkgs/development/python-modules/defeatbeta-api/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    inherit (finalAttrs) version;
> +    hash = "sha256-mUxqDKEyz7+NyzZn89Ml0+eBhRJPVTHWvkGqoFzBi2k=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  # Upstream pins duckdb and ipython exactly; the API it uses is unchanged in
> +  # the versions nixpkgs ships.

comment not needed
