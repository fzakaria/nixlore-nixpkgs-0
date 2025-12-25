From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.go2rtc-client: allow local networking on darwin
Date: Thu, 25 Dec 2025 22:48:07 +0000
Message-ID: <474207.patch.86552a81307f@nixpkgs.nixlore.dev>
In-Reply-To: <474207@nixpkgs.nixlore.dev>
References: <474207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474207/commits/86552a81307f2d36f51dae3407b27bf4daa509ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/go2rtc-client/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/go2rtc-client/default.nix b/pkgs/development/python-modules/go2rtc-client/default.nix
index 571fc3dcb656..25cc4087f92f 100644
--- a/pkgs/development/python-modules/go2rtc-client/default.nix
+++ b/pkgs/development/python-modules/go2rtc-client/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "go2rtc_client" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Module for interacting with go2rtc";
     homepage = "https://github.com/home-assistant-libs/python-go2rtc-client";
