From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comaps: 2026.03.23-5 -> 2026.06.05-11
Date: Sat, 27 Jun 2026 09:25:35 +0000
Message-ID: <535408.rc3485752624@nixpkgs.nixlore.dev>
In-Reply-To: <535408.patch.4b5f0a166da3@nixpkgs.nixlore.dev>
References: <535408@nixpkgs.nixlore.dev> <535408.patch.4b5f0a166da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535408#discussion_r3485752624
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comaps/package.nix b/pkgs/by-name/co/comaps/package.nix
> @@ -1,32 +1,51 @@
> [...]
> +    hash = "sha256-1cq2gDiqeybA7VxjuSUFnlLagdZipdWiuAy5QI1LdZE=";
>    };
>  
>    worldCoasts = fetchurl {
>      url = "https://cdn-fi-1.comaps.app/maps/${toString mapRev}/WorldCoasts.mwm";
> -    hash = "sha256-5LI6itC6LhprVfgGbT/HYy1lzZLZLUe2QoSil0/7kIc=";
> +    hash = "sha256-MLRUPEXvXW2GqYdlxfhS5ODRiiWya4i2U+mpXnqc6rY=";
>    };

Let's put `mapRev` somewhere in `name` so we get an error if we forget to update the hashes
