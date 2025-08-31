From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: split secret provisioning into separate package
Date: Sun, 31 Aug 2025 14:10:12 +0000
Message-ID: <438921.rc2312477776@nixpkgs.nixlore.dev>
In-Reply-To: <438921.patch.709086b5e9cc@nixpkgs.nixlore.dev>
References: <438921@nixpkgs.nixlore.dev> <438921.patch.709086b5e9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438921#discussion_r2312477776
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanidmWithSecretProvisioning/package.nix b/pkgs/by-name/ka/kanidmWithSecretProvisioning/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      };
> +    };
> +
> +    updateScript = [ ];
> +  };
> +
> +  meta = old.meta // {
> +    maintainers = [ ];

I explicitly want this to be a separate set of maintainers. Volunteers welcomed and I can update this PR if you want to chime in.
