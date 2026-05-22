From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_symlink_symbols_and_footprint_libraries_into_ki?= =?utf-8?q?cad-base_so_that_kicad=E2=80=A6?=
Date: Fri, 22 May 2026 20:56:25 +0000
Message-ID: <518028.c4522643733@nixpkgs.nixlore.dev>
In-Reply-To: <518028@nixpkgs.nixlore.dev>
References: <518028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518028#issuecomment-4522643733
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this PR causes `pkgs.kicad.base` to get rebuilt from scratch if I install kicad with `pkgs.kicad.override { compressStep = false; }` (which wasn't the case before). Can this be reasonably addressed?
