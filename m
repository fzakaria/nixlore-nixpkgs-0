From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/treefmt: ignore pnpm-lock.yaml in all directories
Date: Wed, 18 Nov 2026 20:14:46 +0000
Message-ID: <590057.patch.f42d23339bea@nixpkgs.nixlore.dev>
In-Reply-To: <590057@nixpkgs.nixlore.dev>
References: <590057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590057/commits/f42d23339beaab9342d213bb39a38f2617930006
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `pnpm-lock.yaml` doesn't match? Perhaps the other file
name entries are also broken?

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 ci/treefmt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/treefmt.nix b/ci/treefmt.nix
index e338593f9a81..b10917b7bdf8 100644
--- a/ci/treefmt.nix
+++ b/ci/treefmt.nix
@@ -16,7 +16,7 @@
       "*.patch"
       "*.diff"
       "package-lock.json"
-      "pnpm-lock.yaml"
+      "*/pnpm-lock.yaml"
       "go.mod"
       "go.sum"
       ".gitattributes"
