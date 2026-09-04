From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nucleiparser: fix meta.mainProgram
Date: Fri, 04 Sep 2026 05:53:52 +0000
Message-ID: <559749.patch.ba966e2ba99b@nixpkgs.nixlore.dev>
In-Reply-To: <559749@nixpkgs.nixlore.dev>
References: <559749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559749/commits/ba966e2ba99b4f5bebd7a76cc8844334d0e8228f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nucleiparser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nucleiparser/package.nix b/pkgs/by-name/nu/nucleiparser/package.nix
index a7dfb7a42071..3e0264f3c123 100644
--- a/pkgs/by-name/nu/nucleiparser/package.nix
+++ b/pkgs/by-name/nu/nucleiparser/package.nix
@@ -34,6 +34,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/Sinkmanu/nucleiparser/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "nparser";
+    mainProgram = "nparse";
   };
 })
