From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flow-control: set `__structuredAttrs` and `strictDeps`
Date: Mon, 27 Jul 2026 12:52:05 +0000
Message-ID: <546296.patch.4be83f73870b@nixpkgs.nixlore.dev>
In-Reply-To: <546296@nixpkgs.nixlore.dev>
References: <546296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546296/commits/4be83f73870b16aaaa9a2090ba34f2086cfd5e2f
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow-control/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flow-control/package.nix b/pkgs/by-name/fl/flow-control/package.nix
index 40c1155c718f..bf8411c3e96c 100644
--- a/pkgs/by-name/fl/flow-control/package.nix
+++ b/pkgs/by-name/fl/flow-control/package.nix
@@ -39,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.VERSION = finalAttrs.version;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     description = "Programmer's text editor";
     homepage = "https://github.com/neurocyte/flow";
