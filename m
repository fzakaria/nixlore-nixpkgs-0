From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci-cli: 1.0.51932 -> 1.5.0
Date: Thu, 15 Oct 2026 07:29:35 +0000
Message-ID: <574318.patch.d8411338f178@nixpkgs.nixlore.dev>
In-Reply-To: <574318@nixpkgs.nixlore.dev>
References: <574318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574318/commits/d8411338f178fea1336f130e2907ca81394b5fe5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index 0ec3719f756d..bf7640331b7b 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "circleci-cli";
-  version = "1.0.51932";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "CircleCI-Public";
     repo = "circleci-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-PuYC7D/dApn5GWbkopoVPwXwe30mPNn1JLOdGA9lVqQ=";
+    sha256 = "sha256-UzstpYb1YJ9LRk4FzL43suIUSJbZkUo9KlOb1h2CNhk=";
   };
 
-  vendorHash = "sha256-98DjFhqsfYLm61+w2yPg/XGI9CGXn7A1YCPlgap02NE=";
+  vendorHash = "sha256-JhQkQi9JLHqo6gW9gvdwPqb0XRBw0XH/b3oUcZC5giw=";
 
   subPackages = [ "cmd/circleci" ];
 
