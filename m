From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] omegat: use https:// for homepage
Date: Sat, 26 Sep 2026 10:25:19 +0000
Message-ID: <567137.patch.18417762844f@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/18417762844fd5bc0a5c02be9b3de6eb5c144066
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omegat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omegat/package.nix b/pkgs/by-name/om/omegat/package.nix
index 10493a4ed183..f69e9939bdf5 100644
--- a/pkgs/by-name/om/omegat/package.nix
+++ b/pkgs/by-name/om/omegat/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
       tool with fuzzy matching, translation memory, keyword search, glossaries, and
       translation leveraging into updated projects.
     '';
-    homepage = "http://www.omegat.org/";
+    homepage = "https://www.omegat.org/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ t184256 ];
