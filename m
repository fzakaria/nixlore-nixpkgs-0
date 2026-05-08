From: "BlueManCZ" <BlueManCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyprmod: init at 0.4.0
Date: Fri, 08 May 2026 07:56:54 +0000
Message-ID: <505419.c4404733576@nixpkgs.nixlore.dev>
In-Reply-To: <505419@nixpkgs.nixlore.dev>
References: <505419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505419#issuecomment-4404733576
X-GitHub-Login: BlueManCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @sophronesis, thanks again for putting this together! 🙏

Quick upstream heads-up: this PR is pinned to 0.1.0-unstable-2026-03-31, a pre-release commit. I've since tagged [**v0.1.0**](https://github.com/BlueManCZ/hyprmod/releases/tag/v0.1.0) (2026-04-21) and released [**v0.2.0**](https://github.com/BlueManCZ/hyprmod/releases/tag/v0.2.0) yesterday - see the [CHANGELOG](https://github.com/BlueManCZ/hyprmod/blob/main/CHANGELOG.md) for what changed in between. A few of the bundled Python deps got bumped too.

Also worth noting - the repo now ships a `.desktop` entry, scalable icon, and AppStream metainfo under `data/`:

```
data/applications/io.github.bluemancz.hyprmod.desktop
data/icons/hicolor/scalable/apps/io.github.bluemancz.hyprmod.svg
data/metainfo/io.github.bluemancz.hyprmod.metainfo.xml
```

Would you be willing to rebase to **v0.2.0** and install those into their standard prefixes before this gets reviewed? That way NixOS users land on a tagged stable release rather than an old dev snapshot. Happy to help if anything on the upstream side is unclear.

Thanks again for the work here - really appreciated. 💪
