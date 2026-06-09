From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.clip: modernize
Date: Tue, 09 Jun 2026 05:26:26 +0000
Message-ID: <529774.patch.cf3d014d9eb3@nixpkgs.nixlore.dev>
In-Reply-To: <529774@nixpkgs.nixlore.dev>
References: <529774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529774/commits/cf3d014d9eb33fbbcd54673ab9adc05afdf058d5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clip/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix
index a8214e38ea3a..b22a461bd5e7 100644
--- a/pkgs/development/python-modules/clip/default.nix
+++ b/pkgs/development/python-modules/clip/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage {
   version = "unstable-2022-11-17";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "openai";
     repo = "clip";
