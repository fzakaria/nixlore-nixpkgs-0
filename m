From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm-astronaut: Contains components inconsistent with stated license
Date: Sun, 20 Jul 2025 01:10:00 +0000
Message-ID: <426796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426796
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the maintainers @DaniD3v and @uxodb ...

While the sddm-astronaut is *supposed* to be GPL3, it has components that are definitely inconsistent with that:

* ESPACION Font: Only free for personal use under the [1001Fonts Free For Personal Use License](https://www.1001fonts.com/licenses/ffp.html)

* Pixelon Font: Only free for personal use under the [1001Fonts Free For Personal Use License](https://www.1001fonts.com/licenses/ffp.html)

* Arcade Classic Font: Only free for personal use under the [pizzadudedotdk](https://st.1001fonts.net/license/arcadeclassic/pizzadudedotdk.txt) license and [1001Fonts General Font Usage Terms](https://www.1001fonts.com/licenses/general-font-usage-terms.html).

The backgrounds are dicey, too, given that the author of this theme wrote, "Many of the wallpapers and fonts used in this project are very popular and copied from one user to another, so I don't know who the original creator is." I would be particularly worried about the background of the "Jake the Dog" character, given that it's of a character from a series, *Adventure Time*, that is owned by a commercial studio.

Personal use of these backgrounds is probably fine in practice, maybe even fair use. Distribution by the NixOS team, though, is probably a cease-and-desist letter waiting to happen, if not worse.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426796
