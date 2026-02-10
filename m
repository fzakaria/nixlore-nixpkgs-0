From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zexy: 2.4.3 -> 2.4.4
Date: Tue, 10 Feb 2026 00:53:46 +0000
Message-ID: <488910.patch.f9e773742787@nixpkgs.nixlore.dev>
In-Reply-To: <488910@nixpkgs.nixlore.dev>
References: <488910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488910/commits/f9e7737427873e854e12ee3ee55963b41912dd46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zexy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zexy/package.nix b/pkgs/by-name/ze/zexy/package.nix
index b4b01e246383..fb881ad92e63 100644
--- a/pkgs/by-name/ze/zexy/package.nix
+++ b/pkgs/by-name/ze/zexy/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zexy";
-  version = "2.4.3";
+  version = "2.4.4";
 
   src = fetchFromGitLab {
     domain = "git.iem.at";
     owner = "pd";
     repo = "zexy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9f0uYBDBq5lcN/N0uJwC/HBEFcj9b8ZtBHnPAce2s/A=";
+    hash = "sha256-9+kWnfYLSOI2PaFQVzlaq1EjzUeOZvVRomGfWSLNXCw=";
   };
 
   buildInputs = [ puredata ];
