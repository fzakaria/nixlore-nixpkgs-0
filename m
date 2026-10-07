From: "xiongchenyu" <xiongchenyu6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rustdesk-api, rustdesk-server-api: enable structured attributes
Date: Wed, 07 Oct 2026 04:44:55 +0000
Message-ID: <571177.patch.f32ab4dbe0d0@nixpkgs.nixlore.dev>
In-Reply-To: <571177@nixpkgs.nixlore.dev>
References: <571177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571177/commits/f32ab4dbe0d0c9c9d30680289a43d6031a02eccf
X-GitHub-Login: xiongchenyu6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ru/rustdesk-api/package.nix        | 1 +
 pkgs/by-name/ru/rustdesk-server-api/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-api/package.nix b/pkgs/by-name/ru/rustdesk-api/package.nix
index b71b880fa592..14991f04b73b 100644
--- a/pkgs/by-name/ru/rustdesk-api/package.nix
+++ b/pkgs/by-name/ru/rustdesk-api/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
 }:
 buildGoModule rec {
+  __structuredAttrs = true;
   pname = "rustdesk-api";
   version = "2.7";
 
diff --git a/pkgs/by-name/ru/rustdesk-server-api/package.nix b/pkgs/by-name/ru/rustdesk-server-api/package.nix
index 5a821b7da0e6..7fb4712e30a2 100644
--- a/pkgs/by-name/ru/rustdesk-server-api/package.nix
+++ b/pkgs/by-name/ru/rustdesk-server-api/package.nix
@@ -8,6 +8,7 @@
 }:
 
 rustPlatform.buildRustPackage rec {
+  __structuredAttrs = true;
   pname = "rustdesk-server-api";
   version = "0.1.2";
 
