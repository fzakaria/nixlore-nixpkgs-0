From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapyremote: 0.5.3 -> 0.5.4
Date: Sun, 15 Nov 2026 14:45:44 +0000
Message-ID: <588615.patch.a03907633fc1@nixpkgs.nixlore.dev>
In-Reply-To: <588615@nixpkgs.nixlore.dev>
References: <588615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588615/commits/a03907633fc123b3c2286e63fb47ead77e2cc9d8
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soapyremote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index 4cedce98ff72..a0f07f4eee4a 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapyremote";
-  version = "0.5.3";
+  version = "0.5.4";
 
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyRemote";
     tag = "soapy-remote-${finalAttrs.version}";
-    hash = "sha256-+/EhkPJa6IctQ1T82AO0l1Y47YOMRjAoL/QEXnVHOd4=";
+    hash = "sha256-ZXNxXqQeVkq2UMyk5Icy4K1LXxNvr7q+21203Q5K7sA=";
   };
 
   strictDeps = true;
