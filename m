From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] lutris-unwrapped: add maintainer iedame
Date: Tue, 16 Sep 2025 23:29:54 +0000
Message-ID: <443599.patch.90050b625fe8@nixpkgs.nixlore.dev>
In-Reply-To: <443599@nixpkgs.nixlore.dev>
References: <443599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443599/commits/90050b625fe8b52b68546274b75ef51cd087ecd3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
