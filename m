From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qc71_laptop: add LucasFA as maintainer
Date: Fri, 14 Nov 2025 18:07:30 +0000
Message-ID: <461655.patch.bf7ecd898154@nixpkgs.nixlore.dev>
In-Reply-To: <461655@nixpkgs.nixlore.dev>
References: <461655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461655/commits/bf7ecd898154cb6cb1847088564b6a31296567f7
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/qc71_laptop/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/qc71_laptop/default.nix b/pkgs/os-specific/linux/qc71_laptop/default.nix
index 2705375237ce..bd4ca2183635 100644
--- a/pkgs/os-specific/linux/qc71_laptop/default.nix
+++ b/pkgs/os-specific/linux/qc71_laptop/default.nix
@@ -39,7 +39,10 @@ stdenv.mkDerivation rec {
     description = "Linux driver for QC71 laptop";
     homepage = "https://github.com/pobrn/qc71_laptop/";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ aacebedo ];
+    maintainers = with maintainers; [
+      aacebedo
+      lucasfa
+    ];
     platforms = [ "x86_64-linux" ];
   };
 }
