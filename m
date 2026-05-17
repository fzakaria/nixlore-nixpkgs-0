From: "Teddy Ni" <dev@ted.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-futures: set darwinAllowLocalNetworking
Date: Sun, 17 May 2026 22:28:36 +0000
Message-ID: <521389.patch.ab6a19b2cfe4@nixpkgs.nixlore.dev>
In-Reply-To: <521389@nixpkgs.nixlore.dev>
References: <521389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521389/commits/ab6a19b2cfe4a0946e39f6163061561870c525f9
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-futures/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
index a58bd2237356..13ef6eb39594 100644
--- a/pkgs/development/python-modules/requests-futures/default.nix
+++ b/pkgs/development/python-modules/requests-futures/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
     werkzeug
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "requests_futures" ];
 
   meta = {
