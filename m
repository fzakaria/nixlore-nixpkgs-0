From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feishin: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:02 +0000
Message-ID: <594473.patch.2743f7ee0398@nixpkgs.nixlore.dev>
In-Reply-To: <594473@nixpkgs.nixlore.dev>
References: <594473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594473/commits/2743f7ee03981945e79736f6cedaf640d7134bfd
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/fe/feishin/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 07763edfe439..bb82076d893c 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -162,5 +162,8 @@ buildNpmPackage (finalAttrs: {
       jlbribeiro
     ];
   }
-  // lib.optionalAttrs (!webVersion) { mainProgram = "feishin"; };
+  // lib.optionalAttrs (!webVersion) {
+    mainProgram = "feishin";
+    mainDarwinApp = "Feishin.app";
+  };
 })
