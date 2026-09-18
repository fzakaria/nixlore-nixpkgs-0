From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] python3Packages.repl-session: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:53:04 +0000
Message-ID: <564651.patch.f806f2cbfd3a@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/f806f2cbfd3afb719477a93967e8ad6f0bbfcb53
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/repl-session/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/repl-session/default.nix b/pkgs/development/python-modules/repl-session/default.nix
index 94f53e7734b5..1d570ec3c5fd 100644
--- a/pkgs/development/python-modules/repl-session/default.nix
+++ b/pkgs/development/python-modules/repl-session/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage (finalAttrs: {
   pname = "repl-session";
   version = "0.2.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
