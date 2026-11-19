From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] akkoma: bump elixir/erlang version
Date: Thu, 19 Nov 2026 10:10:48 +0000
Message-ID: <590317.patch.00e1c85d458b@nixpkgs.nixlore.dev>
In-Reply-To: <590317@nixpkgs.nixlore.dev>
References: <590317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590317/commits/00e1c85d458bb172dab6afb978fbc42816d6eeb2
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit bumps the Elixir and Erlang versions of the Akkoma package,
which are still using versions from 2024.
---
 pkgs/by-name/ak/akkoma/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
index d446b0d8ea09..823ec7f4d8a2 100644
--- a/pkgs/by-name/ak/akkoma/package.nix
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -9,9 +9,9 @@
 }:
 
 let
-  beamPackages = beam_minimal.packages.erlang_27.overrideScope (
+  beamPackages = beam_minimal.packages.erlang_29.overrideScope (
     final: prev: {
-      elixir = final.elixir_1_17;
+      elixir = final.elixir_1_20;
       rebar3 = final.rebar3WithPlugins {
         plugins = with final; [ pc ];
       };
