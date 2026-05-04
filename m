From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] lora: fix missing webfont output
Date: Mon, 04 May 2026 00:58:48 +0000
Message-ID: <516291.patch.50cec1f6b14d@nixpkgs.nixlore.dev>
In-Reply-To: <516291@nixpkgs.nixlore.dev>
References: <516291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516291/commits/50cec1f6b14d675ce859182a135eba74b195b2d8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lora/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
index 7e1a849c5080..8947b828a6b2 100644
--- a/pkgs/by-name/lo/lora/package.nix
+++ b/pkgs/by-name/lo/lora/package.nix
@@ -10,6 +10,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lora";
   version = "3.021";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "cyrealtype";
     repo = "lora";
