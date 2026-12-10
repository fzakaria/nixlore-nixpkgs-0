From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomm: 0.15.2 -> 0.16.0
Date: Thu, 10 Dec 2026 14:04:35 +0000
Message-ID: <600358.patch.db447bd8a09c@nixpkgs.nixlore.dev>
In-Reply-To: <600358@nixpkgs.nixlore.dev>
References: <600358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600358/commits/db447bd8a09c6eca0764768316c15c85a1664d96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
index 4f988144f6dc..62a8f2e36bbc 100644
--- a/pkgs/by-name/no/nomm/package.nix
+++ b/pkgs/by-name/no/nomm/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nomm";
-  version = "0.15.2";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NOMM-Team";
     repo = "nomm-app";
     tag = "${finalAttrs.version}";
-    hash = "sha256-o9S6Eg2WRzlp6wMnlvM/8jsT7KtoSuwZXZJYRV91iGU=";
+    hash = "sha256-RTggA+qDvaTzbb9gkKqxbDWI/vCRPPeTSgHXuLEc7XA=";
   };
 
   postPatch = ''
