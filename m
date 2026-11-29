From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopeed: enable structuredAttrs for libgopeed
Date: Sun, 29 Nov 2026 01:28:10 +0000
Message-ID: <594831.patch.e61ca8280290@nixpkgs.nixlore.dev>
In-Reply-To: <594831@nixpkgs.nixlore.dev>
References: <594831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594831/commits/e61ca8280290937e4f38025749a8f270a3ca1d33
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 6306ef08198d..d15f8dad1d1a 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -33,6 +33,8 @@ let
     inherit version src;
     pname = "libgopeed";
 
+    __structuredAttrs = true;
+
     vendorHash = "sha256-PLWxyacuJgKmY+0M5p474F9RHw45FXgVVAwhkb8LhgM=";
 
     nativeBuildInputs = [ pkg-config ];
