From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beamPackages.elixir_1_20: 1.20.1 -> 1.20.2
Date: Wed, 24 Jun 2026 13:32:35 +0000
Message-ID: <534950.patch.34bed22d1d87@nixpkgs.nixlore.dev>
In-Reply-To: <534950@nixpkgs.nixlore.dev>
References: <534950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534950/commits/34bed22d1d87f2fe7673b3d5e3449731d4f60555
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elixir-lang/elixir/releases/tag/v1.20.2
(cherry picked from commit 6d9595d031b2bd09c67c5edae5bf576cd19d0fec)
---
 pkgs/development/interpreters/elixir/1.20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.20.nix b/pkgs/development/interpreters/elixir/1.20.nix
index 5e4a1b8fb004..dcc7b9b6b2ae 100644
--- a/pkgs/development/interpreters/elixir/1.20.nix
+++ b/pkgs/development/interpreters/elixir/1.20.nix
@@ -1,6 +1,6 @@
 import ./generic-builder.nix {
-  version = "1.20.1";
-  hash = "sha256-eOYqYcZpHJqgbut0iOrey6CMD3LIvpqc3AU9L/g7a+Y=";
+  version = "1.20.2";
+  hash = "sha256-KSRsXQhh3PX7SUNhuw/POg74XfjkPiZDsv9wdNwFrwA=";
   # https://hexdocs.pm/elixir/1.20.0/compatibility-and-deprecations.html#between-elixir-and-erlang-otp
   minimumOTPVersion = "27";
   maximumOTPVersion = "29";
