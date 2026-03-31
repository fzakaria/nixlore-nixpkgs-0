From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Tue, 31 Mar 2026 06:26:54 +0000
Message-ID: <504935.c4160234646@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4160234646
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hyprland is set to see a large rewrite of the configuration system, which is moving from Hyprlang (the existing format) to Lua, likely without backwards compatibility. The rewrite is still in progress and there's no timeline, but I'll try to get more details.

Ecosystem looks good apart from a few plugin failures. See [this comment](https://github.com/NixOS/nixpkgs/issues/503629#issuecomment-4132332396) for the planned remedy.

One thing of note is that in typical Hyprland fashion a lot of things will break once the release is made. While I haven't looked in detail, the recent and planned rewrites moves a lot of code around and most plugins will *almost certainly* break once the release is out. My two cents is that we should only target minor releases or/and backports for 26.05, and target the next unstable for the next major release. It also gives the users ample time to migrate from Hyprconf to Lua. Home Manager maintainers might also appreciate the extra time to change their module(s) to use the new language.
