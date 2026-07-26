From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.netboost: mark broken
Date: Sun, 26 Jul 2026 23:19:05 +0000
Message-ID: <546114.patch.5446c88be7cb@nixpkgs.nixlore.dev>
In-Reply-To: <546114@nixpkgs.nixlore.dev>
References: <546114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546114/commits/5446c88be7cb200f6c5f4f8f5c249c94b6df919e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 6943574f0e23..2f079bbfeba5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1964,6 +1964,7 @@ let
     "NetLogoR"
     "av"
     "minired" # deprecated on CRAN
+    "netboost" # opens store path in append mode
     "valse"
     # keep-sorted end
 
