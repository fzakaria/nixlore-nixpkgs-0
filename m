From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tf: 2.14.1 -> 2.14.2
Date: Tue, 10 Nov 2026 22:03:58 +0000
Message-ID: <586433.patch.ff1732a2b13e@nixpkgs.nixlore.dev>
In-Reply-To: <586433@nixpkgs.nixlore.dev>
References: <586433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586433/commits/ff1732a2b13ef38f25a5960e17a489051ad9953a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tf/package.nix b/pkgs/by-name/tf/tf/package.nix
index 01e029d985a8..41a2274f3fc9 100644
--- a/pkgs/by-name/tf/tf/package.nix
+++ b/pkgs/by-name/tf/tf/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tf";
-  version = "2.14.1";
+  version = "2.14.2";
 
   src = fetchFromGitHub {
     owner = "dex4er";
     repo = "tf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EBECIr6FU+4MI9wRvoP1Tp5sjgnGgBE5SZ6i/z3l+jo=";
+    hash = "sha256-L7XKSVuzUA5Igse4Oh7fqtT0iM6aqO9k5bpYco39TfI=";
   };
 
-  vendorHash = "sha256-3/W7p2IW2KZtoIw+XjrNlaSgRgaZOEEu8HfKFzlPA2U=";
+  vendorHash = "sha256-aStC8p/IYX3ExclRif4ASiLhX70xExMrUN4VBA74bLE=";
 
   subPackages = [ "." ];
 
