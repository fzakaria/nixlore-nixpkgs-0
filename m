From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] erlang_26: 26.2.5.15 -> 26.2.5.16
Date: Mon, 15 Dec 2025 16:15:02 +0000
Message-ID: <471065.patch.484f446dbae5@nixpkgs.nixlore.dev>
In-Reply-To: <471065@nixpkgs.nixlore.dev>
References: <471065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471065/commits/484f446dbae5cb1f8e286047f7b5822d9d959423
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-26.2.5.16
(cherry picked from commit 21861636298936d3c72b913c7a2cbc12910a5f37)
---
 pkgs/development/interpreters/erlang/26.nix              | 4 ++--
 pkgs/development/interpreters/erlang/generic-builder.nix | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index 30e891baba29..1136b74c4212 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "26.2.5.15";
-  sha256 = "sha256-D2JfB7D9mhbmYvJfjSMbcdNrlYNWa/BfqAeqsbjTZlE=";
+  version = "26.2.5.16";
+  sha256 = "sha256-3WxURI1o/CqN0KK+voUMk6al2mtsrqoniBJpDxKpxPo=";
 }
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index de260ac2a7af..7cdd6702c55c 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -233,6 +233,7 @@ stdenv.mkDerivation (
           homepage = "https://www.erlang.org/";
           downloadPage = "https://www.erlang.org/download.html";
           description = "Programming language used for massively scalable soft real-time systems";
+          changelog = "https://github.com/erlang/otp/releases/tag/OTP-${version}";
 
           longDescription = ''
             Erlang is a programming language used to build massively scalable
