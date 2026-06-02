From: "puttaalu" <ashik@inflo.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] add self to maintainer list
Date: Tue, 02 Jun 2026 19:24:49 +0000
Message-ID: <527265.patch.5d8706c9b27d@nixpkgs.nixlore.dev>
In-Reply-To: <527265@nixpkgs.nixlore.dev>
References: <527265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527265/commits/5d8706c9b27d5ff5bf2c3ec7a42e5f3d3549235b
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 61ee63cf75b6..ece6fa80d158 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25,7 +25,7 @@
    - `keys` is a list of your PGP/GPG key fingerprints.
 
    Specifying a GitHub account is required, because:
-   - you will get invited to the @NixOS/nixpkgs-maintainers team;
+   - you will get invited to the @NixOS/nixpkgs-maintainers teamq;
    - once you are part of the @NixOS org, you can be requested for review;
    - once you can be requested for review, CI will request you review pull requests that modify a package for which you are a maintainer.
 
@@ -445,6 +445,12 @@
     githubId = 567653;
     name = "Andreas Schmid";
   };
+  aashiks = {
+    email = "services@inflo.ws";
+    github = "aashiks";
+    githubId = 202316; 
+    name = "Ashik Salahudeen";
+  };
   abaldeau = {
     email = "andreas@baldeau.net";
     github = "baldo";
