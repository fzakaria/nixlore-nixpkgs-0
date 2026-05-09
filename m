From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add _class=nixosTest to example code
Date: Sat, 09 May 2026 13:29:45 +0000
Message-ID: <518390.patch.92297897cce1@nixpkgs.nixlore.dev>
In-Reply-To: <518390@nixpkgs.nixlore.dev>
References: <518390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518390/commits/92297897cce1c1c1eccb96c13c2fca929e258796
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/writing-nixos-tests.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 8296b4904d3a..4f86a147871b 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -4,6 +4,9 @@ A NixOS test is a module that has the following structure:
 
 ```nix
 {
+  # optional, prevents mixing this with NixOS non-test modules
+  _class = "nixosTest";
+
   # QEMU virtual machines:
   nodes = {
     vm1 =
