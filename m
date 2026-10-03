From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crossover: add x86_64-linux support (builds on #545022)
Date: Sat, 03 Oct 2026 04:55:09 +0000
Message-ID: <566996.rc4171759022@nixpkgs.nixlore.dev>
In-Reply-To: <566996.rc4150066967@nixpkgs.nixlore.dev>
References: <566996@nixpkgs.nixlore.dev> <566996.rc4150066967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566996#discussion_r4171759022
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossover/package.nix b/pkgs/by-name/cr/crossover/package.nix
> @@ -1,73 +1,395 @@
> [...]
> +  # The rpm already ships share/applications/wine.desktop, but that one is
> +  # NoDisplay and just launches whatever .exe you hand it; this is the entry
> +  # for the CrossOver control panel itself.
> +  desktopItem = makeDesktopItem {
> +    name = "crossover";
> +    desktopName = "CrossOver";
> +    comment = "Run your Windows® app on MacOS and Linux";
> +    exec = "crossover";

My mistake. After checking other packages, I see they use only a string as well.
