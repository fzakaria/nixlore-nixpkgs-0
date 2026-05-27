From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Wed, 27 May 2026 08:33:07 +0000
Message-ID: <505244.r4370759617@nixpkgs.nixlore.dev>
In-Reply-To: <505244@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#pullrequestreview-4370759617
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

- Release announcement looks okay https://www.gimp.org/news/2026/03/14/gimp-3-2-released/
- Did **not** check the complete [upstream diff](https://gitlab.gnome.org/GNOME/gimp/-/compare/GIMP_3_0_8...GIMP_3_2_4).
- meson changes seem okay at least `git log --reverse GIMP_3_0_8...GIMP_3_2_4 -p $(fd meson)`
- drawing using some mypaint brushes seem to work
- file associations in desktop file are okay
- Interestingly `pygimp.interp` is now used on MacOS as well https://gitlab.gnome.org/GNOME/gimp/-/commit/abf026fc54c33ddc9e5f31e53c76921f36230c78
- Undesirable python lookup [introduced](https://github.com/GNOME/gimp/commit/c761d78f29278ca2e152a3e2d2210a8ef5c9f275) appears to have resolved itself so https://gitlab.gnome.org/GNOME/gimp/-/merge_requests/2607 is not necessary.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
