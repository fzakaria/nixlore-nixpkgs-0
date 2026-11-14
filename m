From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gerrit: 3.13.10 -> 3.13.11
Date: Sat, 14 Nov 2026 07:33:32 +0000
Message-ID: <588001.patch.e93a8a0fc87b@nixpkgs.nixlore.dev>
In-Reply-To: <588001@nixpkgs.nixlore.dev>
References: <588001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588001/commits/e93a8a0fc87b52ef26a02a7bf12c28c4f9a3964d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
Not-cherry-picked-because: Paths between master and 26.05 diverged
---
 pkgs/by-name/ge/gerrit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index 453b0e02f7a7..ad1b722f7849 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gerrit";
-  version = "3.13.10";
+  version = "3.13.11";
 
   src = fetchurl {
     url = "https://gerrit-releases.storage.googleapis.com/gerrit-${finalAttrs.version}.war";
-    hash = "sha256-Pn06NU4HxaqQ0lp6OGOz32FVFfFor9r1z/A1ewZqkpc=";
+    hash = "sha256-Ir32h/o5Zj8cuT+RX/MNc060Ek9rlKkcGU5UxjG7AuA=";
   };
 
   buildCommand = ''
