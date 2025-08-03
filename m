From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_u?= =?utf-8?q?sing_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appe?= =?utf-8?q?ar_when_using_another_icon_pack?=
Date: Sun, 03 Aug 2025 05:10:23 +0000
Message-ID: <428005.c3146988405@nixpkgs.nixlore.dev>
In-Reply-To: <428005@nixpkgs.nixlore.dev>
References: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005#issuecomment-3146988405
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply. I noticed you have the cog icon for even `cosmic-files`. Since the icon for that is already bundled with the `cosmic-files` package itself, it is quite weird that it isn't displaying. Can you share the output of `fd com.system76.CosmicFiles /run/current-system/sw/share/icons` and `fd com.system76.CosmicFiles /run/current-system/sw/share/icons --print0 | xargs -0 realpath`?
