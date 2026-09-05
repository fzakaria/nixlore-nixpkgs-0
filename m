From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Sat, 05 Sep 2026 00:42:48 +0000
Message-ID: <552984.rc3938852655@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3938852655
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    "--workspace=backend"
> +    "--include=optional"
> +    "--include-workspace-root=false"
> +  ];
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  env.NODE_OPTIONS = "--openssl-legacy-provider";

Why is this necessary?
