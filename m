From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rigel-engine: disable nixpkgs-update
Date: Sun, 11 Oct 2026 18:42:39 +0000
Message-ID: <572915.patch.e9dbfb49df36@nixpkgs.nixlore.dev>
In-Reply-To: <572915@nixpkgs.nixlore.dev>
References: <572915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572915/commits/e9dbfb49df362b739b53bdc608f4db3b0cb91a42
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rigel-engine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rigel-engine/package.nix b/pkgs/by-name/ri/rigel-engine/package.nix
index 090affbf8425..3236fd9d9bee 100644
--- a/pkgs/by-name/ri/rigel-engine/package.nix
+++ b/pkgs/by-name/ri/rigel-engine/package.nix
@@ -13,6 +13,7 @@ stdenv.mkDerivation {
   pname = "rigel-engine";
   version = "0-unstable-2024-05-26";
 
+  # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "lethal-guitar";
     repo = "RigelEngine";
