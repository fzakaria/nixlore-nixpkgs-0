From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] alcarin-tengwar: fix missing webfont output
Date: Mon, 04 May 2026 00:58:35 +0000
Message-ID: <516291.patch.627f4675ebd3@nixpkgs.nixlore.dev>
In-Reply-To: <516291@nixpkgs.nixlore.dev>
References: <516291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516291/commits/627f4675ebd3a1e3084c8f0933d9f2c2509cde32
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcarin-tengwar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/al/alcarin-tengwar/package.nix b/pkgs/by-name/al/alcarin-tengwar/package.nix
index d792aaf678a4..6abb297caf20 100644
--- a/pkgs/by-name/al/alcarin-tengwar/package.nix
+++ b/pkgs/by-name/al/alcarin-tengwar/package.nix
@@ -9,6 +9,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "alcarin-tengwar";
   version = "0.83";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "Tosche";
     repo = "Alcarin-Tengwar";
