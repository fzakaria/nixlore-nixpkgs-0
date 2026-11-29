From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus-rs: 3.8.0 -> 3.10.0
Date: Sun, 29 Nov 2026 01:16:09 +0000
Message-ID: <594829.patch.440035d84c5e@nixpkgs.nixlore.dev>
In-Reply-To: <594829@nixpkgs.nixlore.dev>
References: <594829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594829/commits/440035d84c5e10aa55995bb8f0b20dc16be04f0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminus-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terminus-rs/package.nix b/pkgs/by-name/te/terminus-rs/package.nix
index 731a6318629e..75f662b29342 100644
--- a/pkgs/by-name/te/terminus-rs/package.nix
+++ b/pkgs/by-name/te/terminus-rs/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "terminus-rs";
-  version = "3.8.0";
+  version = "3.10.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gbiagomba";
     repo = "Terminus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i0hIZUV4EryduZvs56fu1pQDs8QIy5s1zBOF1m/gmwk=";
+    hash = "sha256-CtK47sRe1txik/08r7bpSuaEDNyUcrQFCOdO9wB0iIE=";
   };
 
-  cargoHash = "sha256-bru1S9hzdrQ2XqFvBIbDMEQ6778ZmWlOrfLIdvyJWYw=";
+  cargoHash = "sha256-hBDIfTbF2VZaoyiImALL7r78i+HmEfW3Y4S29k66KLE=";
 
   nativeBuildInputs = [ pkg-config ];
 
