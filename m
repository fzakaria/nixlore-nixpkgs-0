From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] hakuneko: mark as insecure
Date: Wed, 02 Sep 2026 19:59:03 +0000
Message-ID: <559268.patch.71fcd8659334@nixpkgs.nixlore.dev>
In-Reply-To: <559268@nixpkgs.nixlore.dev>
References: <559268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559268/commits/71fcd865933414f3c150901a49ce551334b80d3d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hakuneko/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ha/hakuneko/package.nix b/pkgs/by-name/ha/hakuneko/package.nix
index 93a534d2d5b2..bab7e86d7799 100644
--- a/pkgs/by-name/ha/hakuneko/package.nix
+++ b/pkgs/by-name/ha/hakuneko/package.nix
@@ -101,5 +101,8 @@ stdenv.mkDerivation (finalAttrs: {
       "i686-linux"
     ];
     mainProgram = "hakuneko";
+    knownVulnerabilities = [
+      "Uses Electron 6.1.7, which was EOL on February 25, 2020, with many known CVEs"
+    ];
   };
 })
