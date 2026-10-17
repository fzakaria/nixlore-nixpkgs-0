From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/49] python3Packages.zulip-emoji-mapping: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:52 +0000
Message-ID: <575230.patch.50dccf0fc29a@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/50dccf0fc29a6080e1c5343dc49801bc7db6647f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zulip-emoji-mapping/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
index 43973a52ce74..69ae08ba23d7 100644
--- a/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
+++ b/pkgs/development/python-modules/zulip-emoji-mapping/default.nix
@@ -9,7 +9,6 @@ buildPythonPackage (finalAttrs: {
   pname = "zulip-emoji-mapping";
   version = "1.0.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "GearKite";
