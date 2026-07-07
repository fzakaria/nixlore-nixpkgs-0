From: "dmkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: use nodejs_latest to fix Darwin build
Date: Tue, 07 Jul 2026 14:44:32 +0000
Message-ID: <539291.patch.97dd352dc415@nixpkgs.nixlore.dev>
In-Reply-To: <539291@nixpkgs.nixlore.dev>
References: <539291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539291/commits/97dd352dc415e846fb278b773ff476bb38a80afb
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iosevka/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
index 1312abf903dc..326dc45ad92a 100644
--- a/pkgs/by-name/io/iosevka/package.nix
+++ b/pkgs/by-name/io/iosevka/package.nix
@@ -6,6 +6,7 @@
   cctools,
   go-toml,
   ttfautohint-nox,
+  nodejs_latest,
   # Custom font set options.
   # See https://typeof.net/Iosevka/customizer
   # Can be a raw TOML string, or a Nix attrset.
@@ -68,6 +69,7 @@ buildNpmPackage rec {
   };
 
   npmDepsHash = "sha256-tlBxO9K0itXO6Mac4jcygZ6+9kj1gTdmu+rtbL2qdcE=";
+  nodejs = nodejs_latest;
 
   nativeBuildInputs = [
     go-toml
