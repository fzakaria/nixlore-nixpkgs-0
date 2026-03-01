From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oathkeeper: fix ldflags for build info
Date: Sun, 01 Mar 2026 02:46:49 +0000
Message-ID: <495402.patch.2a350494681e@nixpkgs.nixlore.dev>
In-Reply-To: <495402@nixpkgs.nixlore.dev>
References: <495402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495402/commits/2a350494681eab0ab33ec1948c51ec3bec4cb806
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* version and commit changed to `oathkeeper/x/version.go` since at least
  ~0.31.0

Resolves NixOS/nixpkgs#495394
---
 pkgs/by-name/oa/oathkeeper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
index 7801017c0df9..9e586a9fe021 100644
--- a/pkgs/by-name/oa/oathkeeper/package.nix
+++ b/pkgs/by-name/oa/oathkeeper/package.nix
@@ -32,8 +32,8 @@ buildGoModule {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/ory/oathkeeper/internal/driver/config.Version=${version}"
-    "-X github.com/ory/oathkeeper/internal/driver/config.Commit=${commit}"
+    "-X github.com/ory/oathkeeper/x.Version=${version}"
+    "-X github.com/ory/oathkeeper/x.Commit=${commit}"
   ];
 
   meta = {
