From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom-unwrapped: enable structuredAttrs
Date: Mon, 23 Nov 2026 22:56:41 +0000
Message-ID: <592312.patch.d075464ed4f0@nixpkgs.nixlore.dev>
In-Reply-To: <592312@nixpkgs.nixlore.dev>
References: <592312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592312/commits/d075464ed4f0c637e68803f7f65a7409c766f7e6
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcom-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alcom-unwrapped/package.nix b/pkgs/by-name/al/alcom-unwrapped/package.nix
index 87ab4e02ebe7..c3126d56b5c2 100644
--- a/pkgs/by-name/al/alcom-unwrapped/package.nix
+++ b/pkgs/by-name/al/alcom-unwrapped/package.nix
@@ -34,6 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./unity-fhsenv.patch
   ];
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cargo-about
     cargo-tauri.hook
