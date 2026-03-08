From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [Backport release-25.11] Gnome updates 2026-02-14
Date: Sun, 08 Mar 2026 11:46:46 +0000
Message-ID: <495324.c4018903046@nixpkgs.nixlore.dev>
In-Reply-To: <495324@nixpkgs.nixlore.dev>
References: <495324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495324#issuecomment-4018903046
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Friendly asking if you could review this PR @bobby285271 @jtojnar @dasj19 of the GNOME team :)

Especially the mutter 49.3 update contains important fixes for GNOME's fractional scaling and an annoying bug with a second monitor attached, namely:
- Improve native Xwayland scaling support [Michel; [!4731 (merged)](https://github.com/GNOME/mutter/-/merge_requests/4731)]
- Fix Xwayland clients becoming unresponsive on 2nd monitor [Michel; [!4766 (merged)](https://github.com/GNOME/mutter/-/merge_requests/4766)]

[mutter 49.3 release notes](https://gitlab.gnome.org/GNOME/mutter/-/releases/49.3)
