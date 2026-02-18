From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio-headless: set pname and version
Date: Wed, 18 Feb 2026 08:54:19 +0000
Message-ID: <491679.patch.255a93773914@nixpkgs.nixlore.dev>
In-Reply-To: <491679@nixpkgs.nixlore.dev>
References: <491679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491679/commits/255a9377391430a9aa25a50cd0b5fa72cece303e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio-headless/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dr/drawio-headless/package.nix b/pkgs/by-name/dr/drawio-headless/package.nix
index 9fdd07d37e94..9705c8dd0fe8 100644
--- a/pkgs/by-name/dr/drawio-headless/package.nix
+++ b/pkgs/by-name/dr/drawio-headless/package.nix
@@ -8,6 +8,7 @@
 
 writeTextFile {
   name = "${drawio.pname}-headless-${drawio.version}";
+  inherit (drawio) pname version;
 
   executable = true;
   destination = "/bin/drawio";
