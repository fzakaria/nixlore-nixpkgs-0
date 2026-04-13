From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netexec: add letgamer as a maintainer
Date: Mon, 13 Apr 2026 15:00:23 +0000
Message-ID: <509598.patch.a725c6a8268f@nixpkgs.nixlore.dev>
In-Reply-To: <509598@nixpkgs.nixlore.dev>
References: <509598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509598/commits/a725c6a8268f67acbccd239a6edb6391f881f663
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netexec/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index 65c3d0f6a0fb..6193963bdd78 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -96,7 +96,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/Pennyw0rth/NetExec";
     changelog = "https://github.com/Pennyw0rth/NetExec/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ vncsb ];
+    maintainers = with lib.maintainers; [
+      vncsb
+      letgamer
+    ];
     mainProgram = "nxc";
     # FIXME: failing fixupPhase:
     # $ Rewriting #!/nix/store/<hash>-python3-3.11.7/bin/python3.11 to #!/nix/store/<hash>-python3-3.11.7
