From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eaglemode: 0.96.2 -> 0.96.3, modernise
Date: Sat, 04 Oct 2025 13:33:02 +0000
Message-ID: <448527.rc2403976298@nixpkgs.nixlore.dev>
In-Reply-To: <448527.rc2403972590@nixpkgs.nixlore.dev>
References: <448527@nixpkgs.nixlore.dev> <448527.rc2403972590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448527#discussion_r2403976298
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
> @@ -13,6 +13,7 @@
>    librsvg,
>    glib,
>    gtk2,

tbf the only gtk function called is [gtk_init_check](https://github.com/search?q=repo%3AOsndok%2Feaglemode%20gtk&type=code), for which the API didn't change, so we'll probably be fine.
