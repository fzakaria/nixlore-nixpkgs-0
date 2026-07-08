From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fireworks-ai: relax pydantic dependency
Date: Wed, 08 Jul 2026 23:06:11 +0000
Message-ID: <539743.patch.6052db59c2c9@nixpkgs.nixlore.dev>
In-Reply-To: <539743@nixpkgs.nixlore.dev>
References: <539743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539743/commits/6052db59c2c9e12ff807d6a7d74c7e7b5901e080
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index d6df722bb5b7..db50e3bdd5e6 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -59,6 +59,8 @@ buildPythonPackage (finalAttrs: {
     hatch-fancy-pypi-readme
   ];
 
+  pythonRelaxDeps = [ "pydantic" ];
+
   dependencies = [
     aiohttp
     anyio
