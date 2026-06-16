From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.websockify: fix meta.homepage URL
Date: Tue, 16 Jun 2026 12:12:57 +0000
Message-ID: <532305.patch.ce08c9da2f60@nixpkgs.nixlore.dev>
In-Reply-To: <532305@nixpkgs.nixlore.dev>
References: <532305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532305/commits/ce08c9da2f6094594ce098c339cf84b678c5e230
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/websockify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/websockify/default.nix b/pkgs/development/python-modules/websockify/default.nix
index 0c7c67879aa6..e0f4026c48ee 100644
--- a/pkgs/development/python-modules/websockify/default.nix
+++ b/pkgs/development/python-modules/websockify/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "WebSockets support for any application/server";
     mainProgram = "websockify";
-    homepage = "https://github.com/kanaka/websockify";
+    homepage = "https://github.com/novnc/websockify";
     changelog = "https://github.com/novnc/websockify/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.lgpl3Only;
     maintainers = [ ];
