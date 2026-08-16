From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libcamera: re-enable lc-compliance
Date: Sun, 16 Aug 2026 18:00:08 +0000
Message-ID: <553394.patch.2cb012041b6a@nixpkgs.nixlore.dev>
In-Reply-To: <553394@nixpkgs.nixlore.dev>
References: <553394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553394/commits/2cb012041b6aab958db3ca02932767dce319ba6d
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment specifying that it doesn't work is not applicable anymore.
---
 pkgs/by-name/li/libcamera/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
index 00a1c5052e4f..ccc88e65e3c5 100644
--- a/pkgs/by-name/li/libcamera/package.nix
+++ b/pkgs/by-name/li/libcamera/package.nix
@@ -138,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
       softisp-gpu = withSoftispGPU;
       libunwind = false;
       libdw = false;
-      lc-compliance = false; # tries unconditionally to download gtest when enabled
+      lc-compliance = true;
 
       # Documentation breaks binary compatibility.
       # Given that upstream also provides public documentation,
