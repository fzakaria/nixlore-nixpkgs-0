From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.freud-analysis: add debtquity as maintainer
Date: Mon, 26 Oct 2026 20:35:33 +0000
Message-ID: <579385.patch.042a54b837eb@nixpkgs.nixlore.dev>
In-Reply-To: <579385@nixpkgs.nixlore.dev>
References: <579385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579385/commits/042a54b837eb1ac792a097c1b67744e63abb80df
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/freud-analysis/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/freud-analysis/default.nix b/pkgs/development/python-modules/freud-analysis/default.nix
index bec88cab416d..de2b2575c07d 100644
--- a/pkgs/development/python-modules/freud-analysis/default.nix
+++ b/pkgs/development/python-modules/freud-analysis/default.nix
@@ -104,6 +104,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/glotzerlab/freud";
     changelog = "https://github.com/glotzerlab/freud/blob/${finalAttrs.src.tag}/ChangeLog.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
+    maintainers = with lib.maintainers; [
+      doronbehar
+      debtquity
+    ];
   };
 })
