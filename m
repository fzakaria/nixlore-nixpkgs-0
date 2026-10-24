From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] bbot: relax blastdns and puremagic
Date: Sat, 24 Oct 2026 22:50:30 +0000
Message-ID: <578555.patch.a97381422233@nixpkgs.nixlore.dev>
In-Reply-To: <578555@nixpkgs.nixlore.dev>
References: <578555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578555/commits/a97381422233293f92fa35844c174e9865bd9788
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbot/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
index fcb49bd519c8..bd2b8f321a30 100644
--- a/pkgs/by-name/bb/bbot/package.nix
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -15,16 +15,18 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   pythonRelaxDeps = [
+    "blastdns"
+    "cloudcheck"
     "dnspython"
     "idna"
     "lxml"
+    "puremagic"
+    "pyjwt"
     "radixtarget"
     "regex"
     "tabulate"
     "websockets"
     "yara-python"
-    "pyjwt"
-    "cloudcheck"
   ];
 
   build-system = with python3.pkgs; [ hatchling ];
