From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] charles: 5.0 -> 5.0.3
Date: Wed, 07 Jan 2026 04:50:33 +0000
Message-ID: <477629.patch.8338660aa7c0@nixpkgs.nixlore.dev>
In-Reply-To: <477629@nixpkgs.nixlore.dev>
References: <477629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629/commits/8338660aa7c0d34bb008310e88331bdd888b9f1f
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/charles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index 74c4740463dc..20b7886b74d5 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -98,8 +98,8 @@ in
 {
   charles5 = (
     generic {
-      version = "5.0";
-      hash = "sha256-gvspRI3uF7bjE4UBuTGS5+n2h0nKudLtW3sqs2GZIyM=";
+      version = "5.0.3";
+      hash = "sha256-SiZ15ekuAW7AyXBHN5Zel4ZFL/4oNy1td64NQ0GNUhE=";
       platform = "_x86_64";
       jdk = openjdk17-bootstrap;
 
