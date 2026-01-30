From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grc: split man output
Date: Fri, 30 Jan 2026 13:07:52 +0000
Message-ID: <485315.patch.c958f0abf443@nixpkgs.nixlore.dev>
In-Reply-To: <485315@nixpkgs.nixlore.dev>
References: <485315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485315/commits/c958f0abf4435c31e6231584b327a6e08b05487b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grc/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gr/grc/package.nix b/pkgs/by-name/gr/grc/package.nix
index 3483916652e1..a7ec70c0b522 100644
--- a/pkgs/by-name/gr/grc/package.nix
+++ b/pkgs/by-name/gr/grc/package.nix
@@ -39,6 +39,11 @@ python3Packages.buildPythonApplication rec {
     runHook postInstall
   '';
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     homepage = "http://kassiopeia.juls.savba.sk/~garabik/software/grc.html";
     description = "Generic text colouriser";
