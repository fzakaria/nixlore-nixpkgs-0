From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainer-list: drop matrix entries which are not reachable
Date: Wed, 12 Nov 2025 21:44:22 +0000
Message-ID: <461056.patch.1957effcb984@nixpkgs.nixlore.dev>
In-Reply-To: <461056@nixpkgs.nixlore.dev>
References: <461056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461056/commits/1957effcb98417a3be43107f8f079026c7f6d393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d595ea0a4a5..10263f1d9c4f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14282,7 +14282,6 @@
   };
   l3af = {
     email = "L3afMeAlon3@gmail.com";
-    matrix = "@L3afMe:matrix.org";
     github = "L3afMe";
     githubId = 72546287;
     name = "L3af";
@@ -24400,7 +24399,6 @@
   };
   snaki = {
     email = "ek@kyouma.net";
-    matrix = "@snaki:kescher.at";
     name = "emily";
     github = "snaakey";
     githubId = 38018554;
