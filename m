From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] beamPackages.elixir_1_18: 1.18.5 -> 1.18.6
Date: Fri, 30 Oct 2026 19:37:20 +0000
Message-ID: <581101.patch.d4396493f4aa@nixpkgs.nixlore.dev>
In-Reply-To: <581101@nixpkgs.nixlore.dev>
References: <581101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581101/commits/d4396493f4aa7734494629c422ce588ca8314d05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elixir-lang/elixir/releases/tag/v1.18.6
(cherry picked from commit aa373ca7308da3d7043a6b8774b3cf1ef677d5ed)
---
 pkgs/development/interpreters/elixir/1.18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.18.nix b/pkgs/development/interpreters/elixir/1.18.nix
index 12180f1ab732..f90f7d59f039 100644
--- a/pkgs/development/interpreters/elixir/1.18.nix
+++ b/pkgs/development/interpreters/elixir/1.18.nix
@@ -1,6 +1,6 @@
 import ./generic-builder.nix {
-  version = "1.18.5";
-  hash = "sha256-C7RXBjZZbdSgz4jdoOCKv8xfM95ChrYjXIIS/ahX+3Y=";
+  version = "1.18.6";
+  hash = "sha256-hpNv59DeRP6Uc7hRv5XQFWa0bTVBPzxaAD12253deh4=";
   # https://hexdocs.pm/elixir/1.18.0/compatibility-and-deprecations.html#between-elixir-and-erlang-otp
   minimumOTPVersion = "25";
 }
