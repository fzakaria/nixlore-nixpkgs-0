From: "jacobmichels" <jacob.michels2025@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evil-helix: 20250601 -> 20250823
Date: Mon, 25 Aug 2025 01:37:48 +0000
Message-ID: <436627.patch.12b4a6f3cae5@nixpkgs.nixlore.dev>
In-Reply-To: <436627@nixpkgs.nixlore.dev>
References: <436627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436627/commits/12b4a6f3cae57f3639fdc03c3200437f4d0b746c
X-GitHub-Login: jacobmichels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-helix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
index cb029f85ffe2..6a19b159c0de 100644
--- a/pkgs/by-name/ev/evil-helix/package.nix
+++ b/pkgs/by-name/ev/evil-helix/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (final: {
   pname = "evil-helix";
-  version = "20250601";
+  version = "20250823";
 
   src = fetchFromGitHub {
     owner = "usagi-flow";
     repo = "evil-helix";
     tag = "release-${final.version}";
-    hash = "sha256-bsl9ltPXEhkcnnHFAXQMyBCh1qd+UBV0XK2EcJOe+eg=";
+    hash = "sha256-G4oMiXjx+/i9flVRw5M3doHpTGjEDg/27CpBd5zxpEM=";
   };
 
-  cargoHash = "sha256-epI/Xvw0mgc1IoDXpACws7Lsbkj1Xdk7conzJlUqRxY=";
+  cargoHash = "sha256-Mf0nrgMk1MlZkSyUN6mlM5lmTcrOHn3xBNzmVGtApEU=";
 
   nativeBuildInputs = [ installShellFiles ];
 
