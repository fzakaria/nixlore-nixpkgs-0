From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: 3.0 -> 4.2 (2025.1), render using mkdocs
Date: Tue, 05 Aug 2025 00:13:15 +0000
Message-ID: <431002.rc2252827737@nixpkgs.nixlore.dev>
In-Reply-To: <431002.patch.dfa3804378ff@nixpkgs.nixlore.dev>
References: <431002@nixpkgs.nixlore.dev> <431002.patch.dfa3804378ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431002#discussion_r2252827737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payloadsallthethings/mkdocs.patch b/pkgs/by-name/pa/payloadsallthethings/mkdocs.patch
> @@ -0,0 +1,25 @@
> [...]
> +   - pymdownx.tasklist:
> +       custom_checkbox: true
> +-  - pymdownx.emoji:
> +-      emoji_index: !!python/name:material.extensions.emoji.twemoji
> +-      emoji_generator: !!python/name:material.extensions.emoji.to_svg
> ++#  - pymdownx.emoji:
> ++#      emoji_index: !!python/name:material.extensions.emoji.twemoji
> ++#      emoji_generator: !!python/name:material.extensions.emoji.to_svg

It is better to remove the code entirely rather than comment it.
