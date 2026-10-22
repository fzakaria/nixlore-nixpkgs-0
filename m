From: "Jonathan Stacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ngrok: 3.39.10 -> 3.39.12
Date: Thu, 22 Oct 2026 20:03:03 +0000
Message-ID: <577518.patch.a4e99ca5c707@nixpkgs.nixlore.dev>
In-Reply-To: <577518@nixpkgs.nixlore.dev>
References: <577518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577518/commits/a4e99ca5c70730612d26e6e21a25033f75383ce5
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://ngrok.com/docs/gateway/agent/changelog#ngrok-agent-3-39-12-2026-10-21

3.39.12:
- Update Go to 1.27.3 to address recent CA trust issues
- Fix reading and writing the agent config in the Microsoft Store
  (MSIX) build
- Fix the web inspector stalling tunnel traffic when a browser tab
  falls behind

Also includes 3.39.11, which moved to ngrok-go v2.1.1.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Jonathan Stacks <jonstacks@users.noreply.github.com>
---
 pkgs/by-name/ng/ngrok/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index 01292e64a050..9ce4c6818e30 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -6,23 +6,23 @@
 }:
 
 let
-  version = "3.39.10";
+  version = "3.39.12";
   sources = {
     i686-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/3fcY7AHuPyf/ngrok-v3-3.39.10-linux-386";
-      hash = "sha256-D7YyL4y/mQM32Ibb705phAAPd3+ePdzobpdaijNGmOw=";
+      url = "https://bin.ngrok.com/a/jxA7skg74U9/ngrok-v3-3.39.12-linux-386";
+      hash = "sha256-jFjsby9mvdL/oJf/TOnXbHG3bn1G5Eas1ZPOEfsmeYs=";
     };
     x86_64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/jhBAuesrzKn/ngrok-v3-3.39.10-linux-amd64";
-      hash = "sha256-tHXDG0Ce00Jgkb3ni2D64n7e5HDCMgyzBldDwVm5sns=";
+      url = "https://bin.ngrok.com/a/na2RHstMKx3/ngrok-v3-3.39.12-linux-amd64";
+      hash = "sha256-DRTI9rWAwtL0Lt11rRDAFGzKV2XT5G8wCFvvH8j7Nrk=";
     };
     aarch64-linux = fetchurl {
-      url = "https://bin.ngrok.com/a/55PuHLixvyF/ngrok-v3-3.39.10-linux-arm64";
-      hash = "sha256-otHU2Nrrza4FQVO+26lvD6vHhZ8En20WbvJSbvZiCr4=";
+      url = "https://bin.ngrok.com/a/2b3dsZdSECc/ngrok-v3-3.39.12-linux-arm64";
+      hash = "sha256-JUtkiXMdyeSGxJL3dob9oaR5PWlvNk0oDLarDexjuJM=";
     };
     aarch64-darwin = fetchurl {
-      url = "https://bin.ngrok.com/a/aQGG8qqiJvo/ngrok-v3-3.39.10-darwin-arm64";
-      hash = "sha256-0zWkegTd5yaJei51MYfp9I+/QGFsSL4yZpVMe5F1oJ4=";
+      url = "https://bin.ngrok.com/a/dNynZuhY1VP/ngrok-v3-3.39.12-darwin-arm64";
+      hash = "sha256-mb9mYsD9a9Ghzxs0zHbxlFTDMnWNZ/MXNTRNfq+NlMk=";
     };
   };
 in
