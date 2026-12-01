From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mygui: add iedame to maintainers
Date: Tue, 01 Dec 2026 19:14:39 +0000
Message-ID: <596225.patch.114c19beba4f@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225/commits/114c19beba4fab5929751f426347aeea5cec8596
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/my/mygui/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mygui/package.nix b/pkgs/by-name/my/mygui/package.nix
index 4b98c1b69f80..51468fd94f7b 100644
--- a/pkgs/by-name/my/mygui/package.nix
+++ b/pkgs/by-name/my/mygui/package.nix
@@ -75,7 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://mygui.info/";
     changelog = "https://github.com/MyGUI/mygui/releases/tag/MyGUI${finalAttrs.version}";
     description = "Library for creating GUIs for games and 3D applications";
-    maintainers = with lib.maintainers; [ sigmasquadron ];
+    maintainers = with lib.maintainers; [
+      sigmasquadron
+      iedame
+    ];
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
   };
