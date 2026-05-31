From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariannefont: init at 0-unstable-2021-12-05
Date: Sun, 31 May 2026 17:06:01 +0000
Message-ID: <526013.rc3330607882@nixpkgs.nixlore.dev>
In-Reply-To: <526013.rc3329110272@nixpkgs.nixlore.dev>
References: <526013@nixpkgs.nixlore.dev> <526013.rc3329110272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526013#discussion_r3330607882
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mariannefont/package.nix b/pkgs/by-name/ma/mariannefont/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    leaveDotGit = true;
> +    hash = "sha256-outIIWJtUWZW527i9ciP0AT5LGaQDO6IK9Kn6R8w6ZU=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  installPhase = ''

Neat, did not know about that hook. Updated.
