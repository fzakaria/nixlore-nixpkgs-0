From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] publii: mark vulnerable
Date: Thu, 17 Sep 2026 15:00:00 +0000
Message-ID: <564247.patch.93e684e4da5a@nixpkgs.nixlore.dev>
In-Reply-To: <564247@nixpkgs.nixlore.dev>
References: <564247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564247/commits/93e684e4da5aed82c61ecd76ca6e492208f18c95
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index f239f5a5bbe6..2351c5c7a1f0 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -105,5 +105,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [
     ];
     platforms = [ "x86_64-linux" ];
+    knownVulnerabilities = [
+      "Electron 41 is EOL"
+    ];
   };
 })
