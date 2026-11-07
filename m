From: "Kacper Uminski" <kacper@lysator.liu.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: Mark 6.28 as vulnerable
Date: Sat, 07 Nov 2026 16:53:48 +0000
Message-ID: <584573.patch.de6d90430463@nixpkgs.nixlore.dev>
In-Reply-To: <584573@nixpkgs.nixlore.dev>
References: <584573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584573/commits/de6d9043046358a9fbd38cd39b8cae5c41bf3f4f
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Marking old version as insecure
---
 pkgs/by-name/co/codechecker/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index 0f5cd314a845..45873a06ed69 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -90,6 +90,12 @@ python3Packages.buildPythonApplication rec {
       felixsinger
       kacper-uminski
     ];
+    knownVulnerabilities = [
+      "Codechecker 6.28.x will not receive further updates. Codechecker 6.29.x is available in NixOS 26.11 (unstable at the time of writing)"
+      "CVE-2026-84164"
+      "CVE-2026-84161"
+      "CVE-2026-84155"
+    ];
     mainProgram = "CodeChecker";
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
   };
