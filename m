From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beam29Packages.erlang: 29.1.2 -> 29.1.3
Date: Tue, 24 Nov 2026 20:22:48 +0000
Message-ID: <592695.patch.3e887c8835c4@nixpkgs.nixlore.dev>
In-Reply-To: <592695@nixpkgs.nixlore.dev>
References: <592695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592695/commits/3e887c8835c4b89d8ba43983acf1e23a079f252d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.1.3
(cherry picked from commit 9172503bbef8c9003cdc675e25d4e03ec4e8acbf)
---
 pkgs/development/interpreters/erlang/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/29.nix b/pkgs/development/interpreters/erlang/29.nix
index ef612dc0c165..26d5bb392b1c 100644
--- a/pkgs/development/interpreters/erlang/29.nix
+++ b/pkgs/development/interpreters/erlang/29.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "29.1.2";
-  hash = "sha256-bu5ynOJ+hq0hmVG8zEeMQ2nM0CuK6jAyh7XpewcoYXY=";
+  version = "29.1.3";
+  hash = "sha256-4iE84PlRkdVoZVNBOmGc+/kNINGipY4TEyGqJ4PiIFc=";
 }
