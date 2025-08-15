From: =?utf-8?q?Jamer_Jos=C3=A9?= <jamerrq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bumblebee-status: transfer maintainership
Date: Fri, 15 Aug 2025 07:14:21 +0000
Message-ID: <433914.patch.40ac4a26b863@nixpkgs.nixlore.dev>
In-Reply-To: <433914@nixpkgs.nixlore.dev>
References: <433914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433914/commits/40ac4a26b8631eabcbac619d0b04588dae436c5d
X-GitHub-Login: jamerrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bumblebee-status/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bumblebee-status/package.nix b/pkgs/by-name/bu/bumblebee-status/package.nix
index 0b900a17ad3c..3a7972ec5dc3 100644
--- a/pkgs/by-name/bu/bumblebee-status/package.nix
+++ b/pkgs/by-name/bu/bumblebee-status/package.nix
@@ -85,6 +85,6 @@ python3.pkgs.buildPythonPackage {
     mainProgram = "bumblebee-status";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ augustebaum ];
+    maintainers = with maintainers; [ jamerrq ];
   };
 }
