From: "Skylar Hill" <stellarskylark@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nomadnet: Set __structuredAttrs true
Date: Sun, 10 May 2026 19:03:31 +0000
Message-ID: <518805.patch.818c2491bc6b@nixpkgs.nixlore.dev>
In-Reply-To: <518805@nixpkgs.nixlore.dev>
References: <518805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518805/commits/818c2491bc6b26d99705e2e73d15969dea67ee97
X-GitHub-Login: stellarskylark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nomadnet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
index f37a7c5f67eb..10db45598fea 100644
--- a/pkgs/development/python-modules/nomadnet/default.nix
+++ b/pkgs/development/python-modules/nomadnet/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.1.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "markqvist";
     repo = "NomadNet";
