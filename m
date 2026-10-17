From: "Mani Arasteh" <mani.arasteh92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beagleeditor: enable structured attributes
Date: Sat, 17 Oct 2026 13:35:43 +0000
Message-ID: <575263.patch.5eabd5e5b1dd@nixpkgs.nixlore.dev>
In-Reply-To: <575263@nixpkgs.nixlore.dev>
References: <575263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575263/commits/5eabd5e5b1dd4dceba10d6f7f3556a34a41277dd
X-GitHub-Login: ManiProjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beagleeditor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/be/beagleeditor/package.nix b/pkgs/by-name/be/beagleeditor/package.nix
index 671ea542e565..e2d08d1e43c5 100644
--- a/pkgs/by-name/be/beagleeditor/package.nix
+++ b/pkgs/by-name/be/beagleeditor/package.nix
@@ -61,6 +61,8 @@ let
   };
 in
 rustPlatform.buildRustPackage {
+  __structuredAttrs = true;
+
   pname = "beagleeditor";
   inherit version src;
 
