From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/53] emcee: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:34 +0000
Message-ID: <514908.patch.9e33bdbdb549@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/9e33bdbdb5494ffec15027b8a197df1c046be307
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emcee/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/em/emcee/package.nix b/pkgs/by-name/em/emcee/package.nix
index 0352f28b2099..1bc921e4fa5e 100644
--- a/pkgs/by-name/em/emcee/package.nix
+++ b/pkgs/by-name/em/emcee/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
   version = "0.7.0";
 
   src = fetchFromGitHub {
-    owner = "loopwork-ai";
+    owner = "mattt";
     repo = "emcee";
     tag = "v${finalAttrs.version}";
     hash = "sha256-czOUhaPBxzuqZ72Y3TuzZ8r0Ab3OqGbDPZipkcak3Cw=";
@@ -41,8 +41,8 @@ buildGoModule (finalAttrs: {
       You can use emcee to connect Claude Desktop
       and other apps to external tools and data services, similar to ChatGPT plugins.
     '';
-    homepage = "https://github.com/loopwork-ai/emcee";
-    changelog = "https://github.com/loopwork-ai/emcee/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/mattt/emcee";
+    changelog = "https://github.com/mattt/emcee/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "emcee";
