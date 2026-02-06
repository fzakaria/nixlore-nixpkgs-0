From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzportable: set pname
Date: Fri, 06 Feb 2026 22:03:21 +0000
Message-ID: <487765.patch.509f819c9984@nixpkgs.nixlore.dev>
In-Reply-To: <487765@nixpkgs.nixlore.dev>
References: <487765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487765/commits/509f819c9984d84efacc6bd208db799c214800c0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzportable/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nz/nzportable/package.nix b/pkgs/by-name/nz/nzportable/package.nix
index cb6e4f927324..c71f9b0bc0b7 100644
--- a/pkgs/by-name/nz/nzportable/package.nix
+++ b/pkgs/by-name/nz/nzportable/package.nix
@@ -66,6 +66,7 @@ writeShellApplication {
   '';
 
   derivationArgs = {
+    pname = "nzportable";
     inherit version;
     passthru = {
       updateScript = callPackage ./update.nix { };
