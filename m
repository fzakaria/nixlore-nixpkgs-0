From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Restore tt-rss
Date: Mon, 03 Nov 2025 16:47:53 +0000
Message-ID: <457887.rc2487175928@nixpkgs.nixlore.dev>
In-Reply-To: <457887.patch.29411bde1ead@nixpkgs.nixlore.dev>
References: <457887@nixpkgs.nixlore.dev> <457887.patch.29411bde1ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457887#discussion_r2487175928
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix b/pkgs/by-name/tt/tt-rss-plugin-ff-instagram/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    longDescription = ''
> +      Plugin for Tiny Tiny RSS that allows to fetch posts from Instagram user sites.
> +
> +      The name of the plugin in TT-RSS is 'ff_instagram'.
> +    '';
> +    license = licenses.agpl3Plus;
> +    homepage = "https://github.com/wltb/ff_instagram";
> +    maintainers = with maintainers; [ das_j ];

Please remove me from here, I have already migrated away
