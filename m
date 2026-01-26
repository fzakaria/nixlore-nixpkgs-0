From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio-headless: set pname and version
Date: Mon, 26 Jan 2026 22:55:56 +0000
Message-ID: <484200.patch.a786ff71e323@nixpkgs.nixlore.dev>
In-Reply-To: <484200@nixpkgs.nixlore.dev>
References: <484200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484200/commits/a786ff71e323cfc0ec7d0e6cdac1523a7e93095b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio-headless/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dr/drawio-headless/package.nix b/pkgs/by-name/dr/drawio-headless/package.nix
index 6fd3ff4a93a5..09fa2feba7f7 100644
--- a/pkgs/by-name/dr/drawio-headless/package.nix
+++ b/pkgs/by-name/dr/drawio-headless/package.nix
@@ -8,6 +8,7 @@
 
 writeTextFile {
   name = "${drawio.pname}-headless-${drawio.version}";
+  inherit (drawio) pname version;
 
   executable = true;
   destination = "/bin/drawio";
