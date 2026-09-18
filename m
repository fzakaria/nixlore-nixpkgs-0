From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxStable: 1.30.4 -> 1.30.5
Date: Fri, 18 Sep 2026 20:17:37 +0000
Message-ID: <564705.patch.444eb2e4044c@nixpkgs.nixlore.dev>
In-Reply-To: <564705@nixpkgs.nixlore.dev>
References: <564705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564705/commits/444eb2e4044c9b089fff28d33fa9dc7949595a94
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nginx/nginx/releases/tag/release-1.30.5
(cherry picked from commit 88f208323018b54e901d4dda81f3f182b9aaa896)
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 68a9d225a8d7..389192e96cd3 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.30.4";
-  hash = "sha256-QmHckOnkfBxAQSdumqo9SOvi5mT3KOFPqVrmxn1XoIs=";
+  version = "1.30.5";
+  hash = "sha256-bCBWWqIyXLgiFq6AT0pP8YdReQFHWaOBxC3cjhHEkG0=";
 }
