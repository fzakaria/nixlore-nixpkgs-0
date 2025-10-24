From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kdb: mark as broken
Date: Fri, 24 Oct 2025 13:00:17 +0000
Message-ID: <455230.patch.8a7836c36872@nixpkgs.nixlore.dev>
In-Reply-To: <455230@nixpkgs.nixlore.dev>
References: <455230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455230/commits/8a7836c36872607356acd0c2e2983e7a4d11aad0
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kdb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
index 8909caffcef7..9cce793245b0 100644
--- a/pkgs/development/libraries/kdb/default.nix
+++ b/pkgs/development/libraries/kdb/default.nix
@@ -55,6 +55,7 @@ mkDerivation rec {
     mainProgram = "kdb3_sqlite3_dump";
     license = licenses.lgpl2;
     platforms = platforms.linux;
+    broken = true;
     maintainers = with maintainers; [ zraexy ];
   };
 }
