From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lutris-unwrapped: add maintainer iedame
Date: Fri, 26 Sep 2025 00:11:03 +0000
Message-ID: <446194.patch.0e6ad0e5745a@nixpkgs.nixlore.dev>
In-Reply-To: <446194@nixpkgs.nixlore.dev>
References: <446194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446194/commits/0e6ad0e5745aee8041f7449bee27f7ad6043aa5e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90050b625fe8b52b68546274b75ef51cd087ecd3)
---
 pkgs/applications/misc/lutris/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 1b30138301e0..a2952a3f5da5 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -158,6 +158,7 @@ buildPythonApplication rec {
     maintainers = with maintainers; [
       Madouura
       rapiteanu
+      iedame
     ];
     platforms = platforms.linux;
     mainProgram = "lutris";
