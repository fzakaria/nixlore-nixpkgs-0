From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] mongodb-7_0: 7.0.30 -> 7.0.31
Date: Thu, 16 Apr 2026 08:19:03 +0000
Message-ID: <510525.patch.f4d697f1cd48@nixpkgs.nixlore.dev>
In-Reply-To: <510525@nixpkgs.nixlore.dev>
References: <510525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510525/commits/f4d697f1cd482e183dcb99cf6722b0c85d684855
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mongodb.com/docs/manual/release-notes/7.0-changelog/

Fixes: CVE-2026-4147
Fixes: CVE-2026-4148
---
 pkgs/servers/nosql/mongodb/7.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/7.0.nix b/pkgs/servers/nosql/mongodb/7.0.nix
index ade835d7c432..169b829cc7b8 100644
--- a/pkgs/servers/nosql/mongodb/7.0.nix
+++ b/pkgs/servers/nosql/mongodb/7.0.nix
@@ -21,8 +21,8 @@ let
 in
 buildMongoDB {
   inherit avxSupport;
-  version = "7.0.30";
-  hash = "sha256-z0stPphy9EliDkanlDCHJ+ck3p1gUTMQ83uOW7kvlmI=";
+  version = "7.0.31";
+  hash = "sha256-Vk/XsnYut0Hfad/X6LZw6gJX1NHc4/6XT8y1KehpLMk=";
   patches = [
     # ModuleNotFoundError: No module named 'mongo_tooling_metrics':
     # NameError: name 'SConsToolingMetrics' is not defined:
