From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] webkitgtk_4_0: drop
Date: Sat, 18 Oct 2025 08:25:23 +0000
Message-ID: <450065.rc2441798674@nixpkgs.nixlore.dev>
In-Reply-To: <450065.patch.899fd8a26cb3@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev> <450065.patch.899fd8a26cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065#discussion_r2441798674
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
> @@ -8,7 +8,6 @@
>    pkg-config,
>    gtk3,
>    libsoup_2_4,
> -  webkitgtk_4_0,

any reason why you removed this but commented the other occurrences? Not a big deal, but just a little inconsistent.
