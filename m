From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 3.0.4 -> 3.0.6
Date: Sat, 08 Nov 2025 14:33:43 +0000
Message-ID: <459702.c3506599860@nixpkgs.nixlore.dev>
In-Reply-To: <459702@nixpkgs.nixlore.dev>
References: <459702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459702#issuecomment-3506599860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ann: https://www.gimp.org/news/2025/10/06/gimp-3-0-6-released/
Diff: https://gitlab.gnome.org/GNOME/gimp/-/compare/GIMP_3_0_4...GIMP_3_0_6

Bisected it to https://gitlab.gnome.org/GNOME/gimp/-/commit/200397b5db2aae42e5cfefeaab816753e9305f00

Had to also revert https://gitlab.gnome.org/GNOME/gimp/-/commit/2884141dbbcd9d96469bef2a586c95b6be6c46bd to avoid conflict when reverting the above.
