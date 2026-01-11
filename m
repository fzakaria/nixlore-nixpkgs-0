From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sun, 11 Jan 2026 20:13:10 +0000
Message-ID: <475728.rc2680199103@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2680199103
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,164 @@
> [...]
> +  qt6,
> +  gtk3,
> +  gobject-introspection,
> +}:
> +
> +let
> +  libptrscanBinary = fetchzip {
> +    url = "https://github.com/kekeimiku/PointerSearcher-X/releases/download/v0.7.4-dylib/libptrscan_pince-x86_64-unknown-linux-gnu.tar.gz";

~~It's quite weird to use a binary that's uploaded to a different repository with a different version scheme. That repository is also marked archived, so it doesn't seem like the binaries will be maintained there...~~

Ah, it's a dependency. Still, it doesn't look very great that upstream handles it like this...
