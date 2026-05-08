From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-rounded: 4.21.1 -> 4.20.1
Date: Fri, 08 May 2026 22:41:27 +0000
Message-ID: <518207.patch.73f514d36ae0@nixpkgs.nixlore.dev>
In-Reply-To: <518207@nixpkgs.nixlore.dev>
References: <518207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518207/commits/73f514d36ae03ddaf4b24cf074d8e07f0f6da408
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/rounded.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/rounded.nix b/pkgs/applications/window-managers/i3/rounded.nix
index d8acbc93889b..2e2650501546 100644
--- a/pkgs/applications/window-managers/i3/rounded.nix
+++ b/pkgs/applications/window-managers/i3/rounded.nix
@@ -7,7 +7,7 @@
 
 i3.overrideAttrs (oldAttrs: {
   pname = "i3-rounded";
-  version = "4.21.1";
+  version = "4.20.1";
 
   src = fetchFromGitHub {
     owner = "LinoBigatti";
