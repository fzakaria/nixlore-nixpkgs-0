From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmterm: init at 0.5.0
Date: Fri, 31 Jul 2026 06:56:33 +0000
Message-ID: <529197.rc3688637188@nixpkgs.nixlore.dev>
In-Reply-To: <529197.patch.083a72dfcbee@nixpkgs.nixlore.dev>
References: <529197@nixpkgs.nixlore.dev> <529197.patch.083a72dfcbee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529197#discussion_r3688637188
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmterm/package.nix b/pkgs/by-name/mm/mmterm/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "mmterm";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-EKrEKaIA9uAarPJECdR9aqWDBJ2c2l/K+vEZuIVT89o=";
> +  };
> +
> +  cargoHash = "sha256-tkQLxgVjcCX/NfJdyb1XLkzHbNgc3km0YxqiWiB0jkQ=";
> +
> +  doCheck = false;

Please put a comment explaining why the tests are disabled.
If only a few tests are failing (due to the build sandbox), we could instead skip only those tests.
