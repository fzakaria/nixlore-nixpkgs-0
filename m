From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_pkgs.formats.toml:_cryptic_=E2=80=9CError_writing_TOML:_une?= =?utf-8?q?xpected_primitive_type_=E2=80=A6=E2=80=9D_when_list_mixes_strin?= =?utf-8?q?gs_and_attrsets_(yj_backend)?=
Date: Wed, 22 Apr 2026 10:44:09 +0000
Message-ID: <511970.c4295529281@nixpkgs.nixlore.dev>
In-Reply-To: <511970@nixpkgs.nixlore.dev>
References: <511970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511970#issuecomment-4295529281
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this report! I am positive that this should be fixed as of https://github.com/NixOS/nixpkgs/pull/512319 (well, once that lands in nixos-unstable) and a new regression test should cover that case. 

Please re-open and/or let me know if not :)
