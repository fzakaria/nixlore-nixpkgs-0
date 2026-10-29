From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnstwist: remove unused dependencies
Date: Thu, 29 Oct 2026 13:18:34 +0000
Message-ID: <580504.patch.4c8bee9aec03@nixpkgs.nixlore.dev>
In-Reply-To: <580504@nixpkgs.nixlore.dev>
References: <580504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580504/commits/4c8bee9aec03b68fcefb5ee9f307594705c9ecbd
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/dn/dnstwist/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnstwist/package.nix b/pkgs/by-name/dn/dnstwist/package.nix
index 37978ef7a127..674db5252948 100644
--- a/pkgs/by-name/dn/dnstwist/package.nix
+++ b/pkgs/by-name/dn/dnstwist/package.nix
@@ -23,10 +23,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   dependencies = with python3.pkgs; [
     dnspython
     geoip
+    idna
     ppdeep
-    requests
     tld
-    whois
   ];
 
   # Project has no tests
