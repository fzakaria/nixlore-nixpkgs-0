From: "Stig Brautaset" <stig@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] circleci-cli: add stig as maintainer
Date: Wed, 19 Aug 2026 16:31:11 +0000
Message-ID: <554360.patch.b83f0877fa8a@nixpkgs.nixlore.dev>
In-Reply-To: <554360@nixpkgs.nixlore.dev>
References: <554360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554360/commits/b83f0877fa8a0f481b316224a4ce650fee39e1fb
X-GitHub-Login: stig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index 70b86c7b2965..8f7e6e615fe1 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
       Command to enable you to reproduce the CircleCI environment locally and
       run jobs as if they were running on the hosted CircleCI application.
     '';
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ stig ];
     mainProgram = "circleci";
     license = lib.licenses.mit;
     homepage = "https://circleci.com/";
