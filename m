From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] beamPackages.elixir_1_19: 1.19.6 -> 1.19.7
Date: Fri, 30 Oct 2026 19:37:21 +0000
Message-ID: <581101.patch.ca787597fc9f@nixpkgs.nixlore.dev>
In-Reply-To: <581101@nixpkgs.nixlore.dev>
References: <581101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581101/commits/ca787597fc9f9fc099b11ed85a8bf54ca846344e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elixir-lang/elixir/releases/tag/v1.19.7
(cherry picked from commit 943c4b1aca8bdcfa6bbf238d905c4e7020c8a93f)
---
 pkgs/development/interpreters/elixir/1.19.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.19.nix b/pkgs/development/interpreters/elixir/1.19.nix
index bcf0508f189e..e5714d98bfd2 100644
--- a/pkgs/development/interpreters/elixir/1.19.nix
+++ b/pkgs/development/interpreters/elixir/1.19.nix
@@ -1,6 +1,6 @@
 import ./generic-builder.nix {
-  version = "1.19.6";
-  hash = "sha256-IpC1w3vKCKvEtmYqeYScChNWL7RXn/PjypUnLQt7IZc=";
+  version = "1.19.7";
+  hash = "sha256-P0VNvLQbjAyd/hj2MwoZ6vnZGl1QWXu006ojozayTds=";
   # https://hexdocs.pm/elixir/1.19.5/compatibility-and-deprecations.html#between-elixir-and-erlang-otp
   minimumOTPVersion = "26";
   maximumOTPVersion = "28";
