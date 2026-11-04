From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-berry-fetcher: enable structuredAttrs
Date: Wed, 04 Nov 2026 21:42:59 +0000
Message-ID: <583333.patch.aff4c26f82d9@nixpkgs.nixlore.dev>
In-Reply-To: <583333@nixpkgs.nixlore.dev>
References: <583333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583333/commits/aff4c26f82d971ace68bd71b49c7279b4bbbd513
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
index 4edc9469e777..fab67b3b9c63 100644
--- a/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
+++ b/pkgs/by-name/ya/yarn-berry/fetcher/yarn-berry-fetcher.nix
@@ -15,6 +15,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yarn-berry-${toString berryVersion}-fetcher";
   version = "1.3.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "cyberchaos.dev";
     owner = "yuka";
