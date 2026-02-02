From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] coq-kernel: set pname and version
Date: Mon, 02 Feb 2026 11:34:17 +0000
Message-ID: <486244.patch.96a836384397@nixpkgs.nixlore.dev>
In-Reply-To: <486244@nixpkgs.nixlore.dev>
References: <486244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486244/commits/96a836384397df93ec991069f5705c5f4483560c
X-GitHub-Login: shaogme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coq-kernel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/coq-kernel/package.nix b/pkgs/by-name/co/coq-kernel/package.nix
index 630c95cd0f4f..cd9966c52fd6 100644
--- a/pkgs/by-name/co/coq-kernel/package.nix
+++ b/pkgs/by-name/co/coq-kernel/package.nix
@@ -52,6 +52,7 @@ let
     runCommand "coq-kernel-launcher"
       {
         nativeBuildInputs = [ makeWrapper ];
+        inherit (coq-jupyter) pname version;
       }
       ''
         mkdir -p $out/bin
