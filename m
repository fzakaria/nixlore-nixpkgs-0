From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python313Packages.locust-cloud: add changelog to meta
Date: Thu, 30 Oct 2025 14:46:32 +0000
Message-ID: <457006.patch.02c3f819d788@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006/commits/02c3f819d7887d6c9fd3eed690e3477c169e3f5e
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/locust-cloud/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/locust-cloud/default.nix b/pkgs/development/python-modules/locust-cloud/default.nix
index ac503a0593c0..2f259ad21e56 100644
--- a/pkgs/development/python-modules/locust-cloud/default.nix
+++ b/pkgs/development/python-modules/locust-cloud/default.nix
@@ -42,7 +42,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Hosted version of Locust to run distributed load tests";
-    homepage = "https://www.locust.cloud/";
+    homepage = "https://github.com/locustcloud/locust-cloud";
+    changelog = "https://github.com/locustcloud/locust-cloud/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ magicquark ];
   };
