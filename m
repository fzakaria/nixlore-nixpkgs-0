From: "C4N-6" <patetoooman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] espeak-ng: add maintainers C4N-4 and iedame
Date: Thu, 22 Oct 2026 22:06:48 +0000
Message-ID: <577549.patch.f90fcf349302@nixpkgs.nixlore.dev>
In-Reply-To: <577549@nixpkgs.nixlore.dev>
References: <577549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577549/commits/f90fcf34930283869df8e85a95f22b8feb486313
X-GitHub-Login: C4N-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espeak-ng/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/es/espeak-ng/package.nix b/pkgs/by-name/es/espeak-ng/package.nix
index 2dcc47110610..cfe569c2d92e 100644
--- a/pkgs/by-name/es/espeak-ng/package.nix
+++ b/pkgs/by-name/es/espeak-ng/package.nix
@@ -141,7 +141,11 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/espeak-ng/espeak-ng";
     changelog = "https://github.com/espeak-ng/espeak-ng/blob/${src.rev}/ChangeLog.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ aske ];
+    maintainers = with lib.maintainers; [
+      aske
+      C4N-4
+      iedame
+    ];
     platforms = lib.platforms.all;
     mainProgram = "espeak-ng";
   };
