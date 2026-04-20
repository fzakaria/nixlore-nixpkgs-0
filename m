From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.dolphin: set meta.mainProgram to dolphin
Date: Mon, 20 Apr 2026 18:39:11 +0000
Message-ID: <511826.patch.d344b1fd7e51@nixpkgs.nixlore.dev>
In-Reply-To: <511826@nixpkgs.nixlore.dev>
References: <511826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511826/commits/d344b1fd7e51eba220cf967af23b1fa22ebae3a6
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/dolphin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index 1ed6a97e44b3..871b5126da12 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -6,4 +6,6 @@ mkKdeDerivation {
   pname = "dolphin";
 
   extraBuildInputs = [ qtmultimedia ];
+
+  meta.mainProgram = "dolphin";
 }
