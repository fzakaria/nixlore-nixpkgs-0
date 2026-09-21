From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmate: Mark vulnerable
Date: Mon, 21 Sep 2026 11:11:16 +0000
Message-ID: <565502.patch.e0603d1820cb@nixpkgs.nixlore.dev>
In-Reply-To: <565502@nixpkgs.nixlore.dev>
References: <565502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565502/commits/e0603d1820cb7020c50004e713f1acdb0953f515
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5dc8390df86cf6ba39c30767884184562380efe7)
---
 pkgs/by-name/tm/tmate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tm/tmate/package.nix b/pkgs/by-name/tm/tmate/package.nix
index 06dcbdb1d7fc..46ba8b43305f 100644
--- a/pkgs/by-name/tm/tmate/package.nix
+++ b/pkgs/by-name/tm/tmate/package.nix
@@ -57,5 +57,9 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ck3d ];
     mainProgram = "tmate";
+    knownVulnerabilities = [
+      "There are no upstream releases since 2019-11."
+      "CVE-2018-19387"
+    ];
   };
 }
