From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] .github/PULL_REQUEST_TEMPLATE: move "tested basic functionality" under Built
Date: Sat, 10 Oct 2026 21:55:30 +0000
Message-ID: <572612.patch.75a7a633a1ef@nixpkgs.nixlore.dev>
In-Reply-To: <572612@nixpkgs.nixlore.dev>
References: <572612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572612/commits/75a7a633a1efa0e4e43e65c42b0a886c0a2784ff
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 274e26448b8e..928559f34340 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -16,12 +16,12 @@ For new packages please briefly describe the package or provide a link to its ho
   - [ ] x86_64-linux
   - [ ] aarch64-linux
   - [ ] aarch64-darwin
+- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Tested, as applicable:
   - [ ] [Package tests] at `passthru.tests`.
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
 - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
-- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Nixpkgs Release Notes
   - [ ] Package update: when the change is major or breaking.
 - NixOS Release Notes
