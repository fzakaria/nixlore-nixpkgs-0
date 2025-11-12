From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] etcd_3_4: 3.4.38 -> 3.4.39
Date: Wed, 12 Nov 2025 13:50:45 +0000
Message-ID: <460930.patch.947fa468624b@nixpkgs.nixlore.dev>
In-Reply-To: <460930@nixpkgs.nixlore.dev>
References: <460930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460930/commits/947fa468624bb1c79202b6a8697bca8984b83e06
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/etcd-io/etcd/releases/tag/v3.4.39
---
 pkgs/by-name/et/etcd_3_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_4/package.nix b/pkgs/by-name/et/etcd_3_4/package.nix
index ac404468b339..059bafd39d78 100644
--- a/pkgs/by-name/et/etcd_3_4/package.nix
+++ b/pkgs/by-name/et/etcd_3_4/package.nix
@@ -7,13 +7,13 @@
 
 buildGo124Module rec {
   pname = "etcd";
-  version = "3.4.38";
+  version = "3.4.39";
 
   src = fetchFromGitHub {
     owner = "etcd-io";
     repo = "etcd";
     rev = "v${version}";
-    hash = "sha256-+fRmz52ZqQTL8JJmSsufoVJP/FGHez9LliEwGsoCE7s=";
+    hash = "sha256-S1aNEd7pPgSu8vFhXIYFjEvfBG3OtmuKCvD5Zgj0m30=";
   };
 
   proxyVendor = true;
