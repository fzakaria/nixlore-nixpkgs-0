From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: mark with knownVulnerabilities
Date: Sun, 14 Jun 2026 17:20:30 +0000
Message-ID: <531726.patch.c4ec0434705d@nixpkgs.nixlore.dev>
In-Reply-To: <531726@nixpkgs.nixlore.dev>
References: <531726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531726/commits/c4ec0434705d5d29d8e76776e6e984d561239102
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52a5a3bdd7ae63d08c6015a30ee10ae0ae030786)
---
 pkgs/by-name/li/librewolf-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index d279ee6ccf2c..c6384d64ce5a 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -40,6 +40,9 @@ in
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
     mainProgram = "librewolf";
+    knownVulnerabilities = [
+      "librewolf lacks an active committer in nixpkgs, consider using an alternative"
+    ];
   };
   tests = { inherit (nixosTests) librewolf; };
   updateScript = callPackage ./update.nix {
