From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxStable: 1.30.3 -> 1.30.4
Date: Thu, 16 Jul 2026 07:17:45 +0000
Message-ID: <542489.patch.780f6631f37e@nixpkgs.nixlore.dev>
In-Reply-To: <542489@nixpkgs.nixlore.dev>
References: <542489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542489/commits/780f6631f37eea608471761cb4b2a65744d9e5b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nginx/nginx/releases/tag/release-1.30.4

fixes:
- CVE-2026-42533
- CVE-2026-60005
- CVE-2026-56434

(cherry picked from commit 94585324b29e23372861ab40d0aa79e661ffcae4)
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index c67b76e64573..68a9d225a8d7 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.30.3";
-  hash = "sha256-5YI9xvRWEJk975Pr9s/OaCZK9JWMd+h0t9IPNwkAG48=";
+  version = "1.30.4";
+  hash = "sha256-QmHckOnkfBxAQSdumqo9SOvi5mT3KOFPqVrmxn1XoIs=";
 }
