From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: enable strictDeps
Date: Mon, 23 Nov 2026 21:58:46 +0000
Message-ID: <592293.patch.efec2318e124@nixpkgs.nixlore.dev>
In-Reply-To: <592293@nixpkgs.nixlore.dev>
References: <592293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592293/commits/efec2318e124212c5185d4ae9dd0ee6b9186ec64
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 769f3fc14135..5591838d54fa 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -393,6 +393,8 @@ stdenv.mkDerivation (finalAttrs: {
     }
   );
 
+  strictDeps = true;
+
   mesonBuildType = "release";
 
   mesonFlags = [
