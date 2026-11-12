From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaidan: 0.16.0 -> 0.17.0
Date: Thu, 12 Nov 2026 15:17:31 +0000
Message-ID: <587232.patch.9d71fb43ab81@nixpkgs.nixlore.dev>
In-Reply-To: <587232@nixpkgs.nixlore.dev>
References: <587232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587232/commits/9d71fb43ab816385efd2787aa1dea4bce2ea488f
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaidan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index 640ccd540e1d..cc32550f666f 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaidan";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "network";
     repo = "kaidan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-24Gls5FNOPOFg0uXidqe/FnLxraOGfT5OX6FbfdhtuQ=";
+    hash = "sha256-2lhdrtc9UAUpUV6cQe2WZB/L9rLkK1dGIQj2lBE9a9k=";
   };
 
   nativeBuildInputs = [
