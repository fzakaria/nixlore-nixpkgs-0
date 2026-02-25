From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bazaar: set __structuredAttrs and strictDeps
Date: Wed, 25 Feb 2026 02:44:14 +0000
Message-ID: <493892.patch.237097e3b89a@nixpkgs.nixlore.dev>
In-Reply-To: <493892@nixpkgs.nixlore.dev>
References: <493892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493892/commits/237097e3b89aead404ffd9fd1596aa18b8b2ddc1
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazaar/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index 9a154f5a889d..f20c7d115173 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
   version = "0.7.15";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "bazaar-org";
     repo = "bazaar";
