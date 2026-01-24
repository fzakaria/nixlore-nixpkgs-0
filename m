From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! cargo-maintained: init at 0.3.0
Date: Sat, 24 Jan 2026 10:08:57 +0000
Message-ID: <483312.patch.a224681287d0@nixpkgs.nixlore.dev>
In-Reply-To: <483312@nixpkgs.nixlore.dev>
References: <483312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483312/commits/a224681287d0ee279a3c3e0e80117cba884c86c4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-maintained/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-maintained/package.nix b/pkgs/by-name/ca/cargo-maintained/package.nix
index 12fe0ad132f1..4dd6ccd5e17f 100644
--- a/pkgs/by-name/ca/cargo-maintained/package.nix
+++ b/pkgs/by-name/ca/cargo-maintained/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sha256 = "sha256-YKwQjeJf4vZQO6r8ngG0faxVAmxmlKmMhsA9nbdtsbg=";
   };
 
-  cargoHash = "sha256-11vtc/CwV1aHeREzmzO8k1FcebbEp3FKMAJb0v2aQig=";
+  cargoHash = "sha256-BJ0Mky86kf+KDiPh2HuLsaY/ixxUL96P0mcywC7/iCc=";
 
   meta = {
     description = "tool to check crates are up to date";
