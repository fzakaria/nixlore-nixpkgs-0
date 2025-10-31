From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] envoy: update deps hash for bazel_7 7.7.2
Date: Fri, 31 Oct 2025 18:53:36 +0000
Message-ID: <457326.patch.1601263b47bd@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/1601263b47bdfaae0379a7521662e243176448a9
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/en/envoy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 785a1c757e25..def9e25d8536 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -54,8 +54,8 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-EUPWZ8N8wXtnOle8WMLfdxQEdCnTv1JJSbgG39UOoMc=";
-        aarch64-linux = "sha256-WltewtSjwvmYfZQwYAslCCoBdLY1MyO9jnMC/bCzVeg=";
+        x86_64-linux = "sha256-/KLzlLzVhdpSXuINEErzu96ELfVv7cUKrvkU4C6SXPY=";
+        aarch64-linux = "sha256-zEStJ5jgvpzRM3X77FkZEmmkzZ1wbcDGsYFhZN30wl4=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 
