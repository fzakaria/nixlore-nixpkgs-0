From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dependabot-cli: 1.94.0 -> 1.97.0
Date: Sun, 15 Nov 2026 07:30:13 +0000
Message-ID: <588499.patch.265ef4e8e503@nixpkgs.nixlore.dev>
In-Reply-To: <588499@nixpkgs.nixlore.dev>
References: <588499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588499/commits/265ef4e8e503c0cc10814528d17f9e62125d945e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dependabot-cli/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/de/dependabot-cli/package.nix b/pkgs/by-name/de/dependabot-cli/package.nix
index d8e281ecd05b..9a1d04cb84cb 100644
--- a/pkgs/by-name/de/dependabot-cli/package.nix
+++ b/pkgs/by-name/de/dependabot-cli/package.nix
@@ -12,20 +12,20 @@
 }:
 let
   pname = "dependabot-cli";
-  version = "1.94.0";
+  version = "1.97.0";
 
   # `tag` is what `dependabot` uses to find the relevant docker images.
   tag = "nixpkgs-dependabot-cli-${version}";
 
   # Get these hashes from
   # nix run nixpkgs#nix-prefetch-docker -- --image-name ghcr.io/dependabot/proxy --image-tag latest --final-image-name dependabot-update-job-proxy --final-image-tag ${tag}
-  updateJobProxy.imageDigest = "sha256:a39e7ef7188c9a4b36692df47a0e8f876e83199e657cd0b6be00e736fbe03c2f";
-  updateJobProxy.hash = "sha256-5/2v869kKBjxhrhWz7M8eVqLfKghPZw8lbyazdOJ9bs=";
+  updateJobProxy.imageDigest = "sha256:1a409718259fad78e1e579b082629066affe0c9c78a862344cc667c2381548f2";
+  updateJobProxy.hash = "sha256-eHiRqq/U5PQAK9qs2rt3lx2aTx8hzuWM4rfx3qldV7g=";
 
   # Get these hashes from
   # nix run nixpkgs#nix-prefetch-docker -- --image-name ghcr.io/dependabot/dependabot-updater-github-actions --image-tag latest --final-image-name dependabot-updater-github-actions --final-image-tag ${tag}
-  updaterGitHubActions.imageDigest = "sha256:463c173f72e3f1824d0255a864fc0e075e7704a58448973878ad8c1b94f79d52";
-  updaterGitHubActions.hash = "sha256-0zYX1raxkOU30hwLpXOzQQ747xt6WsCxgJY55nlJNlc=";
+  updaterGitHubActions.imageDigest = "sha256:971ef85970beb429463a232fe1396f6154f09142f51ea9328b63396dffa15f16";
+  updaterGitHubActions.hash = "sha256-E8SW3h8nAnCnMY8f3uF4tRST4lgyCQLJQ1HlEpKSPhk=";
 in
 buildGoModule {
   inherit pname version;
@@ -34,10 +34,10 @@ buildGoModule {
     owner = "dependabot";
     repo = "cli";
     rev = "v${version}";
-    hash = "sha256-m7dyJqd1kmjcyqiVTKF/06VRrKHi0n+Gcqp9GDiPJgs=";
+    hash = "sha256-QmDHfUv4UfudogDGOYr4QlpmeVX2FNt6HdzMgbE/sE4=";
   };
 
-  vendorHash = "sha256-48OdlduXPRXzDmfTzM2Kn/gUpdYZ58TDQe5R30FiSDY=";
+  vendorHash = "sha256-19YGTvHC4+jqZC8niAsxl7gH57QPe7CrHakHP4WwrrM=";
 
   ldflags = [
     "-s"
