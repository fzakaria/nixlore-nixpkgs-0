From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] openwebrx: mark as broken
Date: Wed, 29 Jul 2026 15:22:19 +0000
Message-ID: <547121.patch.27cc6b48dc98@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121/commits/27cc6b48dc98bd11a8b77621283ac995c1ae39ce
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openwebrx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openwebrx/package.nix b/pkgs/by-name/op/openwebrx/package.nix
index 9f8872f01847..6ceb2dcb78e1 100644
--- a/pkgs/by-name/op/openwebrx/package.nix
+++ b/pkgs/by-name/op/openwebrx/package.nix
@@ -134,5 +134,7 @@ python3Packages.buildPythonApplication rec {
     description = "Simple DSP library and command-line tool for Software Defined Radio";
     mainProgram = "openwebrx";
     license = lib.licenses.gpl3Only;
+    # Hasn't been updated in a long time, and is broken since 2026-07-14
+    broken = true;
   };
 }
