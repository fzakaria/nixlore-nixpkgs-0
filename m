From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openbsd: add iamanaws as maintainer
Date: Thu, 22 Oct 2026 23:21:20 +0000
Message-ID: <577565.patch.1853a70d8048@nixpkgs.nixlore.dev>
In-Reply-To: <577565@nixpkgs.nixlore.dev>
References: <577565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577565/commits/1853a70d804859c15a6b9d1fe2f4e03070f01cfd
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
index 7bc9aa4c15e9..73b9eb5b8725 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mkDerivation.nix
@@ -91,7 +91,10 @@ lib.makeOverridable (
       strictDeps = true;
 
       meta = {
-        maintainers = with lib.maintainers; [ ericson2314 ];
+        maintainers = with lib.maintainers; [
+          ericson2314
+          iamanaws
+        ];
         platforms = lib.platforms.openbsd;
         license = lib.licenses.bsd2;
       };
