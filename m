From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beam29Packages.erlang: 29.0.6 -> 29.1
Date: Thu, 17 Sep 2026 13:20:15 +0000
Message-ID: <564211.patch.c2aee8f72fa3@nixpkgs.nixlore.dev>
In-Reply-To: <564211@nixpkgs.nixlore.dev>
References: <564211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564211/commits/c2aee8f72fa3dc46143a092b75caea41abe07558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.1
(cherry picked from commit cfce7b719aa0a2ae0584ca30fa4fdd1955e705ef)
---
 pkgs/development/interpreters/erlang/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/29.nix b/pkgs/development/interpreters/erlang/29.nix
index ef7fc237d9a0..a40c8cc08ea8 100644
--- a/pkgs/development/interpreters/erlang/29.nix
+++ b/pkgs/development/interpreters/erlang/29.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "29.0.6";
-  hash = "sha256-k5AsIz5c86XP2lA/MF9NwEJ5hD5Ln/uHqZvjhhsHBwI=";
+  version = "29.1";
+  hash = "sha256-G1YZCdaicgmuZYXIi6g5bRM4nkvJoLb7fGdBCD+NIvQ=";
 }
