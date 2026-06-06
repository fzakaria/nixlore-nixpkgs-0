From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_texlivePackages.lyluatex_1.1.5_=E2=86=92_1.?= =?utf-8?q?1.6?=
Date: Sat, 06 Jun 2026 10:54:31 +0000
Message-ID: <528024.c4638300613@nixpkgs.nixlore.dev>
In-Reply-To: <528024@nixpkgs.nixlore.dev>
References: <528024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528024#issuecomment-4638300613
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't help you right now (nor for the next two-three weeks). I don't think we *want* to update individual packages in `texlivePackages`, and `texliveUnstable` is still some time away... but we could ship lyluatex as a top level package for the time being, then you pass it to `.withPackages` (as documented in #523729, which has not been merged yet, so it's not in the manual).
