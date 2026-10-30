From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circleci-cli: enable structuredAttrs
Date: Fri, 30 Oct 2026 00:48:57 +0000
Message-ID: <580753.patch.29803141998c@nixpkgs.nixlore.dev>
In-Reply-To: <580753@nixpkgs.nixlore.dev>
References: <580753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580753/commits/29803141998cd539d06d521a39dcf0b7f7864a94
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circleci-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ci/circleci-cli/package.nix b/pkgs/by-name/ci/circleci-cli/package.nix
index e55b98bef16c..6de121d2ceb7 100644
--- a/pkgs/by-name/ci/circleci-cli/package.nix
+++ b/pkgs/by-name/ci/circleci-cli/package.nix
@@ -12,6 +12,8 @@ buildGo127Module (finalAttrs: {
   pname = "circleci-cli";
   version = "1.11.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "CircleCI-Public";
     repo = "circleci-cli";
