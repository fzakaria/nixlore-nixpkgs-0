From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] time: split info output
Date: Fri, 30 Jan 2026 13:43:29 +0000
Message-ID: <485332.patch.72162ec353c4@nixpkgs.nixlore.dev>
In-Reply-To: <485332@nixpkgs.nixlore.dev>
References: <485332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485332/commits/72162ec353c4570eddd781551fbd479ac90ed585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/time/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ti/time/package.nix b/pkgs/by-name/ti/time/package.nix
index 6f444565df0b..79b78c261fd9 100644
--- a/pkgs/by-name/ti/time/package.nix
+++ b/pkgs/by-name/ti/time/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./time-1.9-fix-sighandler-prototype-for-c23.patch
   ];
 
+  outputs = [
+    "out"
+    "info"
+  ];
+
   meta = {
     description = "Tool that runs programs and summarizes the system resources they use";
     longDescription = ''
