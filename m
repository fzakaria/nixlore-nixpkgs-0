From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret2: copy files to ZAPRET_BASE
Date: Mon, 19 Oct 2026 07:54:11 +0000
Message-ID: <575872.patch.d2c5b07119af@nixpkgs.nixlore.dev>
In-Reply-To: <575872@nixpkgs.nixlore.dev>
References: <575872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575872/commits/d2c5b07119af46a7b5966837e932b6b5da04fd5e
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
index e7e98f8631f3..ff199d44b320 100644
--- a/pkgs/by-name/za/zapret2/package.nix
+++ b/pkgs/by-name/za/zapret2/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p "$ZAPRET_BASE"
-    for spec in "blockcheck2.sh" "blockcheck2.d" "common" "ipset" "lua"; do
+    for spec in "blockcheck2.sh" "blockcheck2.d" "common" "ipset" "lua" "files"; do
       cp -R "$spec" "$ZAPRET_BASE/"
     done
 
