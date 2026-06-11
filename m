From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] beam.interpreters.erlang_26: 26.2.5.20 -> 26.2.5.21
Date: Thu, 11 Jun 2026 03:15:29 +0000
Message-ID: <530582.patch.e7f162e062ba@nixpkgs.nixlore.dev>
In-Reply-To: <530582@nixpkgs.nixlore.dev>
References: <530582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530582/commits/e7f162e062ba6692063ff5049b2f8b9ac3076d3f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/erlang/otp/releases/tag/OTP-26.2.5.21
---
 pkgs/development/interpreters/erlang/26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index 5bf415296293..75c38f1cc3d0 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 genericBuilder:
 
 genericBuilder {
-  version = "26.2.5.20";
-  hash = "sha256-DEmqigZEMlqqQf71JLSjC0wmWYXprCyt6HOBvH8K/zw=";
+  version = "26.2.5.21";
+  hash = "sha256-z3MTcB6FZwIQW5GxM/gCe1UDonZXnDuyV2kLWuMcL2g=";
 }
