From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clr-loader: mark as broken
Date: Fri, 13 Feb 2026 04:19:07 +0000
Message-ID: <490003.patch.7cc71a0f9c1a@nixpkgs.nixlore.dev>
In-Reply-To: <490003@nixpkgs.nixlore.dev>
References: <490003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490003/commits/7cc71a0f9c1acba1c3baa9374a7189fe0be4c7e6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clr-loader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
index c2f5a35221e0..6362095e170c 100644
--- a/pkgs/development/python-modules/clr-loader/default.nix
+++ b/pkgs/development/python-modules/clr-loader/default.nix
@@ -94,5 +94,6 @@ buildPythonPackage {
     homepage = "https://pythonnet.github.io/clr-loader/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mdarocha ];
+    broken = true;
   };
 }
