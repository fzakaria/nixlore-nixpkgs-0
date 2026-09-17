From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] waveterm: mark EOL & the CVE in its Electron
Date: Thu, 17 Sep 2026 14:59:58 +0000
Message-ID: <564247.patch.2fb3495c52dc@nixpkgs.nixlore.dev>
In-Reply-To: <564247@nixpkgs.nixlore.dev>
References: <564247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564247/commits/2fb3495c52dcff9862bbd903f9d2ce712bfae5ab
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index a3a3c98d5151..b14d711a5127 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -46,6 +46,10 @@ let
       "x86_64-linux"
     ];
     maintainers = [ ];
+    knownVulnerabilities = [
+      "Uses Electron 41.1.0 which is EOL."
+      "CVE-2026-70606"
+    ];
   };
 
   linux = stdenv.mkDerivation {
