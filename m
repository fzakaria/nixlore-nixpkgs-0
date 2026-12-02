From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-media-driver{,-free}: enable `strictDeps` and `__structuredAttrs`
Date: Wed, 02 Dec 2026 20:50:39 +0000
Message-ID: <596800.patch.245e370ff0ec@nixpkgs.nixlore.dev>
In-Reply-To: <596800@nixpkgs.nixlore.dev>
References: <596800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596800/commits/245e370ff0ec31684eebd5b8a53e852d41a19766
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a86518ea1f448dd3109577fbb6609a8a8ae662f2)
---
 pkgs/by-name/in/intel-media-driver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/intel-media-driver/package.nix b/pkgs/by-name/in/intel-media-driver/package.nix
index c3ce1aabaa3f..3b43f51b34c2 100644
--- a/pkgs/by-name/in/intel-media-driver/package.nix
+++ b/pkgs/by-name/in/intel-media-driver/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "intel-media-driver";
   version = "26.3.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "dev"
