From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.sddm: set pname
Date: Mon, 02 Feb 2026 23:40:28 +0000
Message-ID: <486422.patch.ea27ea83e960@nixpkgs.nixlore.dev>
In-Reply-To: <486422@nixpkgs.nixlore.dev>
References: <486422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486422/commits/ea27ea83e960f249f77f93e0ee4266dd70224f44
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/sddm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index 6492b9c1684e..c36e7ee6325c 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -8,6 +8,7 @@
 }:
 runCommand "sddm-wrapped"
   {
+    pname = "sddm";
     inherit (sddm-unwrapped) version outputs;
 
     buildInputs = sddm-unwrapped.buildInputs ++ extraPackages;
