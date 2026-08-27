From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stashcat: init at 6.52.0
Date: Thu, 27 Aug 2026 14:27:12 +0000
Message-ID: <557065.rc3872680372@nixpkgs.nixlore.dev>
In-Reply-To: <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
References: <557065@nixpkgs.nixlore.dev> <557065.patch.c575fb5d8408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557065#discussion_r3872680372
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stashcat/update.py b/pkgs/by-name/st/stashcat/update.py
> @@ -0,0 +1,99 @@
> [...]
> +                + result.stderr.decode(errors="replace")
> +            )
> +
> +
> +def verified_packages() -> bytes:
> +    release = fetch(f"{DIST_URL}/Release")
> +    signature = fetch(f"{DIST_URL}/Release.gpg")
> +    key = fetch(KEY_URL)

I think it would be good to change key to pubKey (or similar)
