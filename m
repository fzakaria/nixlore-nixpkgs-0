From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: add missing `itsdangerous` dependency
Date: Thu, 25 Sep 2025 11:39:46 +0000
Message-ID: <446013.patch.9da386d53c42@nixpkgs.nixlore.dev>
In-Reply-To: <446013@nixpkgs.nixlore.dev>
References: <446013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446013/commits/9da386d53c42c622a1bd836205e5bf4ab9d8ba9d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context:
 - https://github.com/open-webui/open-webui/discussions/17572
 - https://github.com/NixOS/nixpkgs/issues/445959
---
 pkgs/by-name/op/open-webui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 903aeba2c55b..c39ee38a5062 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -127,6 +127,7 @@ python3Packages.buildPythonApplication rec {
       googleapis-common-protos
       httpx
       iso-639
+      itsdangerous
       langchain
       langchain-community
       langdetect
