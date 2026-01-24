From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .devcontainer: change nixfmt-rfc-style to nixfmt
Date: Sat, 24 Jan 2026 00:10:27 +0000
Message-ID: <483221.patch.a808535edc44@nixpkgs.nixlore.dev>
In-Reply-To: <483221@nixpkgs.nixlore.dev>
References: <483221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483221/commits/a808535edc44131002b81bb3ad0417a98ab282db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been 5 months. We're probably good to go now.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit e830065e8d22de525c7dc7c36cd32d4c76b04721)
---
 .devcontainer/devcontainer.json | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/.devcontainer/devcontainer.json b/.devcontainer/devcontainer.json
index 7d5f60ba9b7f..21413b4fe79e 100644
--- a/.devcontainer/devcontainer.json
+++ b/.devcontainer/devcontainer.json
@@ -5,9 +5,7 @@
     "ghcr.io/devcontainers/features/nix:1": {
       // fails in the devcontainer sandbox, enable sandbox via config instead
       "multiUser": false,
-      // TODO: nixfmt-rfc-style → nixfmt (once it's in a stable release)
-      // https://github.com/NixOS/nixpkgs/issues/425583
-      "packages": "nixpkgs.nixd,nixpkgs.nixfmt-rfc-style",
+      "packages": "nixpkgs.nixd,nixpkgs.nixfmt",
       "useAttributePath": true,
       "extraNixConfig": "experimental-features = nix-command flakes,sandbox = true"
     }
