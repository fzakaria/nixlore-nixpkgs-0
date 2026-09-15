From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sof-tools: 2.14.3 -> 2.15
Date: Tue, 15 Sep 2026 13:10:06 +0000
Message-ID: <563579.patch.bb6173463289@nixpkgs.nixlore.dev>
In-Reply-To: <563579@nixpkgs.nixlore.dev>
References: <563579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563579/commits/bb61734632899222a08456363a8b370f6c3dc5c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sof-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sof-tools/package.nix b/pkgs/by-name/so/sof-tools/package.nix
index 57fe06d8302a..e13f1005c9aa 100644
--- a/pkgs/by-name/so/sof-tools/package.nix
+++ b/pkgs/by-name/so/sof-tools/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sof-tools";
-  version = "2.14.3";
+  version = "2.15";
 
   src = fetchFromGitHub {
     owner = "thesofproject";
     repo = "sof";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eFK00qQ2BAajxWDl2La2+8Lj6GUUfeUAFhK5TC4XkCM=";
+    hash = "sha256-RiprZUYwDFjHmnQAItRxqYPqAdt0G91dl2xNLCeKAkQ=";
   };
 
   postPatch = ''
