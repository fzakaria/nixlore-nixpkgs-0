From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 12.0.2 -> 12.0.2+security-01, fix CVE-2025-6023 & CVE-2025-6197
Date: Fri, 18 Jul 2025 20:59:37 +0000
Message-ID: <426488.patch.b4e90fefae3e@nixpkgs.nixlore.dev>
In-Reply-To: <426488@nixpkgs.nixlore.dev>
References: <426488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426488/commits/b4e90fefae3e5a709f4c5aa25dd4b51c037f8353
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v12.0.2%2Bsecurity-01
(cherry picked from commit d07c0298aff036a9b0c0b6f39254898b18803c42)
---
 pkgs/servers/monitoring/grafana/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 4cb2f21ece02..0420de60e86f 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -40,7 +40,7 @@ let
 in
 buildGoModule rec {
   pname = "grafana";
-  version = "12.0.2";
+  version = "12.0.2+security-01";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -52,7 +52,7 @@ buildGoModule rec {
     owner = "grafana";
     repo = "grafana";
     rev = "v${version}";
-    hash = "sha256-Nzx7QAAON/cWLqadL2IpdRunFNNoXE8PPYrquqPvWfk=";
+    hash = "sha256-aMbxBDLikmUBZwfZQPLcCCk8BpMeQ7Pj1li4p28aZ88=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
