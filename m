From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mypyllant: remove unused fetchpatch2
Date: Fri, 02 Jan 2026 10:58:29 +0000
Message-ID: <476206.patch.4044a949cb80@nixpkgs.nixlore.dev>
In-Reply-To: <476206@nixpkgs.nixlore.dev>
References: <476206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476206/commits/4044a949cb808b48d6a15286cd5c13b414721d57
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/mypyllant/package.nix       | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
index 4d2d6a607474..4faa428147a9 100644
--- a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
@@ -1,7 +1,6 @@
 {
   buildHomeAssistantComponent,
   fetchFromGitHub,
-  fetchpatch2,
   lib,
 
   # dependencies
