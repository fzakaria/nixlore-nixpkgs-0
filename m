From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonoscli: 0.3.5 -> 0.3.6
Date: Mon, 16 Nov 2026 17:22:11 +0000
Message-ID: <589100.patch.261a0de63c75@nixpkgs.nixlore.dev>
In-Reply-To: <589100@nixpkgs.nixlore.dev>
References: <589100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589100/commits/261a0de63c75173978036d9ea2d4158f528752fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonoscli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonoscli/package.nix b/pkgs/by-name/so/sonoscli/package.nix
index 3966c4ccd822..251c0c3b316e 100644
--- a/pkgs/by-name/so/sonoscli/package.nix
+++ b/pkgs/by-name/so/sonoscli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sonoscli";
-  version = "0.3.5";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "steipete";
     repo = "sonoscli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d9CJgACzEUDy3h/HKv48iKftIzWl8GY3UO/z5VL3TIU=";
+    hash = "sha256-bs4I2oniIiXX4tAOKp5wszqNmxhylSVAx7PJW8CI2us=";
   };
 
-  vendorHash = "sha256-9jK3jKbFp+5WSQfMbNzwIB55bC5KScZOaFHItffTF00=";
+  vendorHash = "sha256-3Ei1hS9iW134frWdbvHN1rNsN3i1NiX1aydomdxeQUo=";
 
   subPackages = [ "cmd/sonos" ];
 
