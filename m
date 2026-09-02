From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] beam29Packages.erlang: 29.0.5 -> 29.0.6
Date: Wed, 02 Sep 2026 00:46:59 +0000
Message-ID: <558957.patch.d05c12dbf817@nixpkgs.nixlore.dev>
In-Reply-To: <558957@nixpkgs.nixlore.dev>
References: <558957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558957/commits/d05c12dbf817e8099deb951505a3bea56244554f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-29.0.6
(cherry picked from commit 6ae09b584d2f3778d87b07dae157d3895a99d937)
---
 pkgs/development/interpreters/erlang/29.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/29.nix b/pkgs/development/interpreters/erlang/29.nix
index 9fda7f7ae580..ef7fc237d9a0 100644
--- a/pkgs/development/interpreters/erlang/29.nix
+++ b/pkgs/development/interpreters/erlang/29.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "29.0.5";
-  hash = "sha256-7fA+raUlkNcjAmbV6NkZolty3SPxMTt/M9drjtVn5Ig=";
+  version = "29.0.6";
+  hash = "sha256-k5AsIz5c86XP2lA/MF9NwEJ5hD5Ln/uHqZvjhhsHBwI=";
 }
