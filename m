From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verdict: 1.4.4 -> 1.4.5
Date: Wed, 29 Apr 2026 15:34:01 +0000
Message-ID: <514755.patch.6bff33ab178a@nixpkgs.nixlore.dev>
In-Reply-To: <514755@nixpkgs.nixlore.dev>
References: <514755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514755/commits/6bff33ab178abcb57f62eb4fba6192c0599a96c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verdict/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/verdict/package.nix b/pkgs/by-name/ve/verdict/package.nix
index 96eba1249fa2..9f5da10db9d4 100644
--- a/pkgs/by-name/ve/verdict/package.nix
+++ b/pkgs/by-name/ve/verdict/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "verdict";
-  version = "1.4.4";
+  version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "sandialabs";
     repo = "verdict";
     tag = finalAttrs.version;
-    hash = "sha256-8RUFag3XsWsrvVXsz/+ARTHfmGAJ6giQApn+XDwslMQ=";
+    hash = "sha256-4buaRxZGznC70GxGjyVdLMJVxwMReNh5IroO1qkBLuQ=";
   };
 
   nativeBuildInputs = [
