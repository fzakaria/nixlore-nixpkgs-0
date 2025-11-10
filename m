From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: remove iedame
Date: Mon, 10 Nov 2025 13:43:37 +0000
Message-ID: <460343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460343
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove iedame from maintainers and all packages.

So long, and thanks for all the fish.

Please consider adopting one of the orphaned packages if you have the bandwidth to do so.
```
rg "iedame"
maintainers/maintainer-list.nix
10843:  iedame = {
10845:    github = "iedame";

maintainers/github-teams.json
223:      "iedame": 60272,

pkgs/applications/science/electronics/librepcb/default.nix
66:      iedame

pkgs/applications/science/misc/vite/default.nix
63:    maintainers = with lib.maintainers; [ iedame ];

pkgs/applications/misc/lutris/default.nix
160:      iedame

pkgs/applications/graphics/xournalpp/default.nix
89:      iedame

pkgs/by-name/mi/microsoft-edge/package.nix
277:      iedame

pkgs/by-name/sp/spotify/darwin.nix
51:      iedame

pkgs/by-name/si/simulide/package.nix
175:      iedame

pkgs/by-name/ba/backrest/package.nix
122:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ke/keka/package.nix
36:      iedame

pkgs/by-name/un/unciv/package.nix
76:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/bl/bloodspilot-server/package.nix
33:      iedame

pkgs/by-name/bl/bloodspilot-client/package.nix
46:      iedame

pkgs/by-name/sg/sgt-puzzles/package.nix
97:      iedame

pkgs/by-name/sl/sloth-app/package.nix
42:      iedame

pkgs/by-name/ge/geogebra6/package.nix
28:      iedame

pkgs/by-name/ge/getdp/package.nix
54:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ge/geogebra/package.nix
51:      iedame

pkgs/development/python-modules/img2pdf/default.nix
106:      iedame

pkgs/by-name/al/alure/package.nix
31:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ad/adwsteamgtk/package.nix
51:      iedame

pkgs/by-name/fr/freedink/package.nix
122:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/pg/pgbackrest/package.nix
63:      iedame

pkgs/by-name/fr/freeorion/package.nix
92:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/fr/fritzing/package.nix
135:      iedame

pkgs/by-name/sc/scanmem/package.nix
61:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ra/rare/package.nix
59:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/we/wesnoth/package.nix
163:      iedame

pkgs/by-name/gh/ghostscript/package.nix
252:      iedame

pkgs/by-name/po/podman-tui/package.nix
58:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/po/pomodoro-gtk/package.nix
63:      iedame

pkgs/by-name/vo/vorta/package.nix
105:      iedame

pkgs/by-name/go/gogdl/package.nix
35:    maintainers = with maintainers; [ iedame ];

pkgs/by-name/_1/_1password-cli/package.nix
96:      iedame

pkgs/by-name/_1/_1password-gui/package.nix
38:      iedame

pkgs/by-name/ar/aranym/package.nix
57:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/mt/mtpaint/package.nix
69:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ar/arduino-ide/package.nix
37:      iedame

pkgs/by-name/gm/gmsh/package.nix
116:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/st/stats/package.nix
40:      iedame

pkgs/by-name/bb/bbedit/package.nix
37:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/xp/xpilot-ng/package.nix
49:      iedame

pkgs/by-name/mu/museum/package.nix
64:      iedame

pkgs/by-name/en/ente-desktop/package.nix
145:      iedame

pkgs/by-name/en/ente-cli/package.nix
91:      iedame

pkgs/by-name/en/ente-auth/package.nix
117:      iedame

pkgs/by-name/en/ente-web/package.nix
88:      iedame

pkgs/by-name/cu/cutemaze/package.nix
54:      iedame

pkgs/by-name/cu/cutechess/package.nix
41:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/fa/fallout-ce/package.nix
99:      iedame

pkgs/by-name/fa/fallout2-ce/package.nix
103:      iedame

pkgs/by-name/ty/typioca/package.nix
39:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ff/fflogs/package.nix
37:      iedame

pkgs/by-name/li/lincity/package.nix
83:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/me/megasync/package.nix
155:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/bo/borgbackup/package.nix
156:      iedame

pkgs/by-name/bo/bolt-launcher/package.nix
158:      iedame

pkgs/by-name/ro/robodoc/package.nix
60:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ne/nethack/package.nix
239:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/lu/lugaru/package.nix
69:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/lu/ludusavi/package.nix
128:      iedame

pkgs/by-name/fi/filezilla/package.nix
75:      iedame

pkgs/by-name/op/opensurge/package.nix
67:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/op/openlierox/package.nix
87:      iedame

pkgs/by-name/is/istat-menus/package.nix
53:      iedame

pkgs/by-name/ri/ringracers/package.nix
119:      iedame

pkgs/by-name/li/libfilezilla/package.nix
47:      iedame

pkgs/by-name/ap/appcleaner/package.nix
35:      iedame

pkgs/by-name/li/lincity-ng/package.nix
82:      iedame

pkgs/by-name/mo/mountain-duck/package.nix
35:      iedame

pkgs/by-name/ga/garden-of-coloured-lights/package.nix
44:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/he/heroic-unwrapped/legendary.nix
40:    maintainers = with maintainers; [ iedame ];

pkgs/by-name/he/heroic-unwrapped/package.nix
127:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
45:    maintainers = with lib.maintainers; [ iedame ];

pkgs/by-name/ru/runescape/package.nix
104:        iedame
157:      iedame

pkgs/by-name/cy/cyberduck/package.nix
56:      iedame

pkgs/by-name/nv/nvd/package.nix
42:      iedame

pkgs/by-name/it/itsycal/package.nix
36:      iedame

pkgs/by-name/pr/pro-office-calculator/package.nix
37:      iedame

pkgs/by-name/fl/flightgear/package.nix
111:      iedame
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460343
base-commit: 1facedc6d09ed24d2bdd31eb4c2d727f94ea2d32
