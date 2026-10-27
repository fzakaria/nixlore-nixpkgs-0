From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci-cli: 1.5.0 -> 1.11.0
Date: Tue, 27 Oct 2026 10:04:55 +0000
Message-ID: <579607.patch.afac6eec592a@nixpkgs.nixlore.dev>
In-Reply-To: <579607@nixpkgs.nixlore.dev>
References: <579607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579607/commits/afac6eec592ac10085f4b491e426eee777947f4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index bf7640331b7b..e55b98bef16c 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "circleci-cli";
-  version = "1.5.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "CircleCI-Public";
     repo = "circleci-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-UzstpYb1YJ9LRk4FzL43suIUSJbZkUo9KlOb1h2CNhk=";
+    sha256 = "sha256-MNGQu6qNobTI5XCqKZp6WfJpnEhqF69LYyy9kCBo4GQ=";
   };
 
-  vendorHash = "sha256-JhQkQi9JLHqo6gW9gvdwPqb0XRBw0XH/b3oUcZC5giw=";
+  vendorHash = "sha256-XvpGwAD67mqzHZcrhVKD0bGUGgfBRSkaFnoLHPDAQAE=";
 
   subPackages = [ "cmd/circleci" ];
 
