From: "Etienne Robert" <etiennerobert33@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: add meta.mainProgram
Date: Mon, 30 Nov 2026 15:26:12 +0000
Message-ID: <595616.patch.badfe69ad60b@nixpkgs.nixlore.dev>
In-Reply-To: <595616@nixpkgs.nixlore.dev>
References: <595616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595616/commits/badfe69ad60b80587a46278d009e205cc88bf56e
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/kh/khal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index 95213d1d1a9b..ed20d6f4b0f6 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -96,5 +96,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/pimutils/khal/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ antonmosich ];
+    mainProgram = "khal";
   };
 })
