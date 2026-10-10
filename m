From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] .github/PULL_REQUEST_TEMPLATE.md: move binary and nixpkgs-review testing under "Tested"
Date: Sat, 10 Oct 2026 21:55:31 +0000
Message-ID: <572612.patch.848ad0dcfee8@nixpkgs.nixlore.dev>
In-Reply-To: <572612@nixpkgs.nixlore.dev>
References: <572612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572612/commits/848ad0dcfee8bf2fd253a625cdcc8cdd5dab153d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 928559f34340..558b873537c2 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -16,12 +16,12 @@ For new packages please briefly describe the package or provide a link to its ho
   - [ ] x86_64-linux
   - [ ] aarch64-linux
   - [ ] aarch64-darwin
-- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
 - Tested, as applicable:
+  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
+  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
   - [ ] [Package tests] at `passthru.tests`.
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
-- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
 - Nixpkgs Release Notes
   - [ ] Package update: when the change is major or breaking.
 - NixOS Release Notes
