From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitch-dl: 3.3.1 -> 3.3.2
Date: Sat, 15 Aug 2026 03:59:50 +0000
Message-ID: <552879.patch.c08161c0a3b2@nixpkgs.nixlore.dev>
In-Reply-To: <552879@nixpkgs.nixlore.dev>
References: <552879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552879/commits/c08161c0a3b26aa9e7dad45385eb4a951104b09b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
index 4f4e2e67a697..f5767e4b5a8e 100644
--- a/pkgs/by-name/tw/twitch-dl/package.nix
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "twitch-dl";
-  version = "3.3.1";
+  version = "3.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ihabunek";
     repo = "twitch-dl";
     tag = finalAttrs.version;
-    hash = "sha256-scGTGlAt1k6eS8O3thrlJpVv3vZe2lKNBxtDYIBWOPg=";
+    hash = "sha256-c9vWmpaq6A6njl72TAQFVgBFjwWVfZPUwHvOaJyJY3w=";
   };
 
   nativeBuildInputs = [
