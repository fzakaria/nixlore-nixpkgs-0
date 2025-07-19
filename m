From: "silmaril" <github@silmaril.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add silmaril
Date: Sat, 19 Jul 2025 18:15:54 +0000
Message-ID: <426724.patch.3dc61865392f@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724/commits/3dc61865392f9b7ba2399a006613f2159ce24847
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 50888cbe5111..b14a8bb01898 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2,18 +2,18 @@
   List of NixOS maintainers.
    ```nix
    handle = {
-     # Required
-     name = "Your name";
+   # Required
+   name = "Your name";
 
-     # Optional, but at least one of email, matrix or githubId must be given
-     email = "address@example.org";
-     matrix = "@user:example.org";
-     github = "GithubUsername";
-     githubId = your-github-id;
+   # Optional, but at least one of email, matrix or githubId must be given
+   email = "address@example.org";
+   matrix = "@user:example.org";
+   github = "GithubUsername";
+   githubId = your-github-id;
 
-     keys = [{
+   keys = [{
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
-     }];
+   }];
    };
    ```
 
@@ -30,14 +30,14 @@
    Specifying a GitHub account ensures that you automatically:
    - get invited to the @NixOS/nixpkgs-maintainers team ;
    - once you are part of the @NixOS org, OfBorg will request you review
-     pull requests that modify a package for which you are a maintainer.
+   pull requests that modify a package for which you are a maintainer.
 
    `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
    If `github` begins with a numeral, `handle` should be prefixed with an underscore.
    ```nix
    _1example = {
-     github = "1example";
+   github = "1example";
    };
    ```
 
@@ -23311,6 +23311,12 @@
     github = "silky";
     githubId = 129525;
   };
+  silmaril = {
+    name = "silmaril";
+    email = "nix@silmaril.de";
+    github = "silmaril42";
+    githubId = 31900904;
+  };
   sils = {
     name = "Silas Schöffel";
     email = "sils@sils.li";
