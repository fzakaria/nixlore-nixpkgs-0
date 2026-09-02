From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beam27Packages.erlang: 27.3.4.16 -> 27.3.4.17
Date: Wed, 02 Sep 2026 00:46:57 +0000
Message-ID: <558957.patch.7fae6559fb9b@nixpkgs.nixlore.dev>
In-Reply-To: <558957@nixpkgs.nixlore.dev>
References: <558957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558957/commits/7fae6559fb9b4b91a6d2847986015c253de731f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-27.3.4.17
(cherry picked from commit a3ca8fe84ec6feaee2528b36d70175f58c754888)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index 676f4328f10b..ca19a264f12b 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "27.3.4.16";
-  hash = "sha256-OEz/X3HzcgmX9gyg8RrcMKEVsu7X8PW60G3SfLl0O3Y=";
+  version = "27.3.4.17";
+  hash = "sha256-os1xGN+3boKGehVKtuM0Buetb56IGhn8SRuoHlJg5bA=";
 }
