From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fixup! cargo-maintained: init at 0.3.0
Date: Sat, 24 Jan 2026 10:08:56 +0000
Message-ID: <483312.patch.9efdcd6d090a@nixpkgs.nixlore.dev>
In-Reply-To: <483312@nixpkgs.nixlore.dev>
References: <483312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483312/commits/9efdcd6d090aa8cfad758ee73874fa45446fb4bf
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-maintained/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-maintained/package.nix b/pkgs/by-name/ca/cargo-maintained/package.nix
index 157b4cb77709..12fe0ad132f1 100644
--- a/pkgs/by-name/ca/cargo-maintained/package.nix
+++ b/pkgs/by-name/ca/cargo-maintained/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "JonathanWoollett-Light";
     repo = "cargo-maintained";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-111yjFUV+o7vv5bYD8nxSWHOXOBnDEk36xze90wYuNg=";
+    sha256 = "sha256-YKwQjeJf4vZQO6r8ngG0faxVAmxmlKmMhsA9nbdtsbg=";
   };
 
   cargoHash = "sha256-11vtc/CwV1aHeREzmzO8k1FcebbEp3FKMAJb0v2aQig=";
