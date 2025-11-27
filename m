From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity: remove dontFixup, fix 'app is "damaged"'
Date: Thu, 27 Nov 2025 03:52:41 +0000
Message-ID: <465483.patch.21b40cc8991e@nixpkgs.nixlore.dev>
In-Reply-To: <465483@nixpkgs.nixlore.dev>
References: <465483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465483/commits/21b40cc8991ef1dc570877bcf7b5276b2703bc8f
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/antigravity/package.nix b/pkgs/by-name/an/antigravity/package.nix
index 2361e94577db..ca56db0b01cb 100644
--- a/pkgs/by-name/an/antigravity/package.nix
+++ b/pkgs/by-name/an/antigravity/package.nix
@@ -60,8 +60,6 @@ in
   tests = { };
   updateScript = ./update.js;
 
-  dontFixup = hostPlatform.isDarwin;
-
   meta = {
     mainProgram = "antigravity";
     description = "Agentic development platform, evolving the IDE into the agent-first era";
