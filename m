From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whichllm: fix description
Date: Thu, 04 Jun 2026 00:50:18 +0000
Message-ID: <527806.patch.12681f52ad4b@nixpkgs.nixlore.dev>
In-Reply-To: <527806@nixpkgs.nixlore.dev>
References: <527806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527806/commits/12681f52ad4bfc67a18ba618f758b5e40cb4c827
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whichllm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index 8bdf145dd472..47677f3102df 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "whichllm" ];
 
   meta = {
-    description = "Find the local LLM that actually runs and performs best on your hardware. Ranked by real, recency-aware benchmarks, not parameter count. One command, run it instantly";
+    description = "Find the local LLM that actually runs and performs best on your hardware";
     homepage = "https://github.com/Andyyyy64/whichllm";
     changelog = "https://github.com/Andyyyy64/whichllm/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
