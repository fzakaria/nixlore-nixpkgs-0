From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] normcap: relax zxing-cpp dependency constraint
Date: Sun, 02 Aug 2026 00:18:46 +0000
Message-ID: <548268.patch.539e81699027@nixpkgs.nixlore.dev>
In-Reply-To: <548268@nixpkgs.nixlore.dev>
References: <548268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548268/commits/539e81699027a2e5d0133a50a353dbb60c734dc0
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/normcap/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index e6a3da9b82b4..57157ae084cd 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -46,6 +46,7 @@ ps.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "jeepney"
     "shiboken6"
+    "zxing-cpp"
   ];
 
   build-system = [
