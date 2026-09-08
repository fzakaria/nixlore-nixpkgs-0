From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3lock-fancy: fix version; enable strictDeps, structuredAttrs
Date: Tue, 08 Sep 2026 00:22:16 +0000
Message-ID: <561098.patch.537fe8126985@nixpkgs.nixlore.dev>
In-Reply-To: <561098@nixpkgs.nixlore.dev>
References: <561098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561098/commits/537fe8126985edec5539b0c2e966087910b893e4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3lock-fancy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3lock-fancy/package.nix b/pkgs/by-name/i3/i3lock-fancy/package.nix
index a84feedfe2a7..ca9b2743eb4c 100644
--- a/pkgs/by-name/i3/i3lock-fancy/package.nix
+++ b/pkgs/by-name/i3/i3lock-fancy/package.nix
@@ -17,7 +17,10 @@
 
 stdenv.mkDerivation {
   pname = "i3lock-fancy";
-  version = "unstable-2023-04-28";
+  version = "0.2-unstable-2023-04-28";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "meskarune";
