From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-dts2repl: unstable-2026-05-05 -> unstable-2026-05-13
Date: Sat, 16 May 2026 02:28:24 +0000
Message-ID: <520701.patch.4014b3e85bc2@nixpkgs.nixlore.dev>
In-Reply-To: <520701@nixpkgs.nixlore.dev>
References: <520701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520701/commits/4014b3e85bc21bb3cc7fd718cb289b8ec0c1a58b
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renode-dts2repl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-dts2repl/package.nix b/pkgs/by-name/re/renode-dts2repl/package.nix
index ddf0fb45e802..f4f22b370b09 100644
--- a/pkgs/by-name/re/renode-dts2repl/package.nix
+++ b/pkgs/by-name/re/renode-dts2repl/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "renode-dts2repl";
-  version = "0-unstable-2026-05-05";
+  version = "0-unstable-2026-05-13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "antmicro";
     repo = "dts2repl";
-    rev = "3137db4ec2c85749cfc57bf05b460529d4e52a94";
-    hash = "sha256-PHtt31DGvOWgutgqbBcOr2vjdvnjaJmCTpRbHtx8MJw=";
+    rev = "5563a217559e9d75a97ba5753e195aa79f243fb2";
+    hash = "sha256-b/+fI9ChtV1JtcSUghl1W1D+xoTNri1vdka1Bvh3Y1g=";
   };
 
   nativeBuildInputs = [
