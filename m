From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmvs: modernize
Date: Sat, 28 Nov 2026 21:02:04 +0000
Message-ID: <594714.patch.15988d541c3b@nixpkgs.nixlore.dev>
In-Reply-To: <594714@nixpkgs.nixlore.dev>
References: <594714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594714/commits/15988d541c3b324b5ea3687635a75496dbd73f4c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/op/openmvs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openmvs/package.nix b/pkgs/by-name/op/openmvs/package.nix
index c8e524c02154..cabac9d3215f 100644
--- a/pkgs/by-name/op/openmvs/package.nix
+++ b/pkgs/by-name/op/openmvs/package.nix
@@ -38,6 +38,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   version = "2.4.0";
   pname = "openmvs";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cdcseacave";
     repo = "openmvs";
