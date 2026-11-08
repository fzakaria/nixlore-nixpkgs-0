From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] headroom: remove opentelemetry-api dependency relax
Date: Sun, 08 Nov 2026 22:59:58 +0000
Message-ID: <585167.patch.0305c298983b@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/0305c298983b43ac88dfa7e2bde8f5a4c74b522f
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed any more after the recent OpenTelemetry update.
---
 pkgs/by-name/he/headroom/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index f6f4290315f3..ab4036183f4e 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -143,7 +143,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     # Upstream only raised these floors for CVE fixes
     "click"
-    "opentelemetry-api"
   ];
   inherit dependencies;
 
