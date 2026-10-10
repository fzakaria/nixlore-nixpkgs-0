From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] .github/PULL_REQUEST_TEMPLATE: put contribution guidelines and llm policy first
Date: Sat, 10 Oct 2026 21:55:29 +0000
Message-ID: <572612.patch.529f54f4eb66@nixpkgs.nixlore.dev>
In-Reply-To: <572612@nixpkgs.nixlore.dev>
References: <572612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572612/commits/529f54f4eb66953e66be7b63ccd1384dd7b41b5c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index c11ee204d16b..274e26448b8e 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -10,6 +10,8 @@ For new packages please briefly describe the package or provide a link to its ho
 
 <!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->
 
+- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
+- [ ] Follows the [automation/AI policy].
 - Built on platform:
   - [ ] x86_64-linux
   - [ ] aarch64-linux
@@ -25,8 +27,6 @@ For new packages please briefly describe the package or provide a link to its ho
 - NixOS Release Notes
   - [ ] Module addition: when adding a new NixOS module.
   - [ ] Module update: when the change is significant.
-- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
-- [ ] Follows the [automation/AI policy].
 
 [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
 [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
