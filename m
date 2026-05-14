From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: 25.09.3 -> 25.09.4
Date: Thu, 14 May 2026 18:12:15 +0000
Message-ID: <520163.patch.02e12dbf32b1@nixpkgs.nixlore.dev>
In-Reply-To: <520163@nixpkgs.nixlore.dev>
References: <520163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520163/commits/02e12dbf32b12ff07613c0c10d2fa58e1bd26112
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f7c91d08f14a9aa2ff610a8b67d9a6638c4b2785)
---
 pkgs/by-name/an/anki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index b63d5b76a152..c66f73e5761b 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -35,10 +35,10 @@ let
   yarn-berry = yarn-berry_4;
 
   pname = "anki";
-  version = "25.09.3";
-  rev = "3890e12c9e48c028c3f12aa58cb64bd9f8895e30";
+  version = "25.09.4";
+  rev = "d52ca669f6deac5966b1c5035bc2dc77c78d3260";
 
-  srcHash = "sha256-vpAWrZAXqm775sn1I5unPb8L9cqaRqPrVEc4A8SxPOk=";
+  srcHash = "sha256-brwJjsqjiCd+QDZoB9Pv3TJxTTAfDm8KtYFvJhJpELk=";
   cargoHash = "sha256-qcB+r9VzBz6ACZaXPL26MOxxtb/h2OIuxyc54vUgfPM=";
   yarnHash = "sha256-EmKeHORr/+qsDzAwtearMi7qodcCgjeAQcy+79HL7Vg=";
   pythonDeps = map (meta: {
