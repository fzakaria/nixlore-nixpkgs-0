From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Fri, 27 Nov 2026 10:52:20 +0000
Message-ID: <585467.rc4718480997@nixpkgs.nixlore.dev>
In-Reply-To: <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
References: <585467@nixpkgs.nixlore.dev> <585467.patch.3a42198914d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467#discussion_r4718480997
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esdb/package.nix b/pkgs/by-name/es/esdb/package.nix
> @@ -2,12 +2,14 @@
> [...]
> +  python3,
> +  sqlite,
>    perl,
>    aspell,
> +  hunspell,
> +  zip,
>    dos2unix,
> +  libiconv,

Not blocking: is there a reason for moving this line and `zip` in the function definition?
