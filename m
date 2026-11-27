From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp: security issues < 3.3.2
Date: Fri, 27 Nov 2026 20:07:28 +0000
Message-ID: <563459.c7227197586@nixpkgs.nixlore.dev>
In-Reply-To: <563459@nixpkgs.nixlore.dev>
References: <563459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563459#issuecomment-7227197586
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

| CVE | Upstream issue | Fixed in 3.2.x | Fixed in 3.3.x |
|---|---|---|---|
| CVE-2026-78465 | [16578](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16578) | 3.2.6 | 3.3.2 |
| CVE-2026-79902 | [16582](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16582) | 3.2.6 | 3.3.2 |
| CVE-2026-80101 | [16583](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16583) | 3.2.6 | 3.3.2 |
| CVE-2026-82324 | [16584](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16584) | 3.2.6 | 3.3.2 |
| CVE-2026-82328 | [16585](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16585) | 3.2.6 | 3.3.2 |
| CVE-2026-82330 | [16586](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16586) | 3.2.6 | 3.3.2 |
| CVE-2026-82343 | [16587](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16587) | 3.2.6 | 3.3.2 |
| CVE-2026-90947 | [16682](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16682) | 3.2.6 | 3.3.2 |
| CVE-2026-90948 | [16742](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16742) | 3.2.8 | 3.3.2 |
| CVE-2026-90949 | [16753](https://gitlab.gnome.org/GNOME/gimp/-/work_items/16753) | 3.2.8 | 3.3.2 |

All upstream issues are closed. Fixes are in [GIMP_3_2_6](https://gitlab.gnome.org/GNOME/gimp/-/tags/GIMP_3_2_6), [GIMP_3_2_8](https://gitlab.gnome.org/GNOME/gimp/-/tags/GIMP_3_2_8), and 3.3.2 (development; no stable 3.3 tag yet).

nixos-unstable is fixed by #562061 (3.2.4 → 3.2.6) and #582505 (3.2.6 → 3.2.8); current GIMP is 3.2.8.

nixos-26.05 still has 3.0.8; #562061 has the failed-backport label. If 26.05 is supported, keep this issue open for a backport or split it out; otherwise update the title, link the two PRs, and close for NIXPKGS-2026-2569.
