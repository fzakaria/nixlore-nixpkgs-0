From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-alertmanager: 0.35.0 -> 0.35.1
Date: Fri, 27 Nov 2026 22:01:07 +0000
Message-ID: <594354.patch.24cf4c607a28@nixpkgs.nixlore.dev>
In-Reply-To: <594354@nixpkgs.nixlore.dev>
References: <594354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594354/commits/24cf4c607a282585ee0bde16dbddd53e15ea27d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/prometheus/alertmanager/releases/tag/v0.35.1

(cherry picked from commit 46243e00105d5b8190d21628edd4fc8dafc06156)
---
 pkgs/by-name/pr/prometheus-alertmanager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
index bba1d40a11ff..652b3c306c05 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/package.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "alertmanager";
-  version = "0.35.0";
+  version = "0.35.1";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "alertmanager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5LvztWE9NyidvondMWQtDG1N2HpGHV3Urz9kNrUk7B0=";
+    hash = "sha256-PGGZCdamxZjsINnVxbHQZQ0uJ93XVn+7f6mOvDTX3Sg=";
   };
 
   postPatch = ''
