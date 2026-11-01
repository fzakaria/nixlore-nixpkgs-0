From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tinygo: enable structuredAttrs
Date: Sun, 01 Nov 2026 18:53:41 +0000
Message-ID: <581881.patch.f63cf85adda9@nixpkgs.nixlore.dev>
In-Reply-To: <581881@nixpkgs.nixlore.dev>
References: <581881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581881/commits/f63cf85adda95da4e9a5c163cddd5ab08e25bdf1
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index a189fe1198d8..729b6b5b7f6b 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -40,6 +40,8 @@ buildGoModule (finalAttrs: {
   pname = "tinygo";
   version = "0.43.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tinygo-org";
     repo = "tinygo";
