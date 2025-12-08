From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedifetcher: drop
Date: Mon, 08 Dec 2025 17:24:57 +0000
Message-ID: <469036.rc2599477965@nixpkgs.nixlore.dev>
In-Reply-To: <469036.patch.254464551c6c@nixpkgs.nixlore.dev>
References: <469036@nixpkgs.nixlore.dev> <469036.patch.254464551c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469036#discussion_r2599477965
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -570,6 +570,7 @@ mapAliases {
>    fcitx5-skk-qt = throw "'fcitx5-skk-qt' has been renamed to/replaced by 'qt6Packages.fcitx5-skk-qt'"; # Converted to throw 2025-10-27
>    fcitx5-unikey = throw "'fcitx5-unikey' has been renamed to/replaced by 'qt6Packages.fcitx5-unikey'"; # Converted to throw 2025-10-27
>    fcitx5-with-addons = throw "'fcitx5-with-addons' has been renamed to/replaced by 'qt6Packages.fcitx5-with-addons'"; # Converted to throw 2025-10-27
> +  fedifetcher = throw "'fedifetcher' has been removed because upstream deprecated it following a similar native feature in Mastodon."; # Added 2025-12-08

It seems to me that upstream has only [deprecated running the tool as a github action](https://github.com/nanos/FediFetcher/blob/176d5779aab7c641b2c2d76a48e106d8515853c8/README.md?plain=1#L4-L6). I suppose this can still be run as a [cron job, or systemd timer](https://github.com/nanos/FediFetcher/wiki).
