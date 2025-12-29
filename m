From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk: replace `systemd` with `systemdLibs`
Date: Mon, 29 Dec 2025 14:10:45 +0000
Message-ID: <463759.c3696639100@nixpkgs.nixlore.dev>
In-Reply-To: <463759@nixpkgs.nixlore.dev>
References: <463759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463759#issuecomment-3696639100
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All seems good to me with both `iotas` (specifically when exporting a note to PDF) and `font-manager` both depending on `webkitgtk_6_0`. I haven't built `webkitgtk_4_1` and tested a dependent package but I'm willing to take the risk :). (It did pass the `configurePhase`).
