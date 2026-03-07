From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: 3.7.0-unstable-2026-01-12 -> 3.7.0-unstable-2026-03-03
Date: Sat, 07 Mar 2026 22:07:42 +0000
Message-ID: <496290.rc2900684481@nixpkgs.nixlore.dev>
In-Reply-To: <496290.patch.e6c0ce1279aa@nixpkgs.nixlore.dev>
References: <496290@nixpkgs.nixlore.dev> <496290.patch.e6c0ce1279aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496290#discussion_r2900684481
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -22,21 +22,26 @@
>    libopus,
>    tinyxml-2,
>    qt5, # Needed for musescore 3.X
> +  pkgs,

No! Add fetch patch instead of pkgs
