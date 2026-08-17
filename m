From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routersploit: fix build
Date: Mon, 17 Aug 2026 21:30:39 +0000
Message-ID: <553721.patch.a5b6f697f1fc@nixpkgs.nixlore.dev>
In-Reply-To: <553721@nixpkgs.nixlore.dev>
References: <553721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553721/commits/a5b6f697f1fce90035a3cc895e2c9397ff4dfabb
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/routersploit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/routersploit/package.nix b/pkgs/by-name/ro/routersploit/package.nix
index 42d174baf7cc..b20801ea7a5a 100644
--- a/pkgs/by-name/ro/routersploit/package.nix
+++ b/pkgs/by-name/ro/routersploit/package.nix
@@ -26,6 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       pysnmp
       requests
       setuptools
+      standard-pkg-resources
     ]
     ++ lib.optionals (pythonAtLeast "3.13") [
       standard-telnetlib
