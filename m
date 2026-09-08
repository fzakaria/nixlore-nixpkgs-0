From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] in-formant: fix version; enable strictDeps, structuredAttrs
Date: Tue, 08 Sep 2026 00:59:28 +0000
Message-ID: <561111.patch.270721686f6e@nixpkgs.nixlore.dev>
In-Reply-To: <561111@nixpkgs.nixlore.dev>
References: <561111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561111/commits/270721686f6ee7af83af50dcbe362f13f4a11514
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/in-formant/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/in-formant/package.nix b/pkgs/by-name/in/in-formant/package.nix
index df102858fa98..0100c3d11482 100644
--- a/pkgs/by-name/in/in-formant/package.nix
+++ b/pkgs/by-name/in/in-formant/package.nix
@@ -19,7 +19,10 @@
 
 stdenv.mkDerivation {
   pname = "in-formant";
-  version = "unstable-2022-09-15";
+  version = "3.1.2-unstable-2022-09-15";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "in-formant";
