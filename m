From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: quote the name of the removed package in the alias throw
Date: Wed, 25 Nov 2026 22:14:46 +0000
Message-ID: <593318.patch.927ea08535b4@nixpkgs.nixlore.dev>
In-Reply-To: <593318@nixpkgs.nixlore.dev>
References: <593318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593318/commits/927ea08535b476685d9d1fda1816600b610c7367
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 7b98737bac68..d3df20135db7 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -706,7 +706,7 @@ We use jbidwatcher as an example for a discontinued project here.
 
     ```nix
     {
-      jbidwatcher = throw "jbidwatcher was discontinued in march 2021"; # added 2021-03-15
+      jbidwatcher = throw "'jbidwatcher' was discontinued in march 2021"; # added 2021-03-15
     }
     ```
 
