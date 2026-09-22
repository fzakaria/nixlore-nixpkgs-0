From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caelestia-cli: 1.1.2 -> 1.1.3
Date: Tue, 22 Sep 2026 13:44:50 +0000
Message-ID: <565845.patch.b635c2438c9a@nixpkgs.nixlore.dev>
In-Reply-To: <565845@nixpkgs.nixlore.dev>
References: <565845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565845/commits/b635c2438c9a1c885e06e322da69f2bbc3526c29
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/ca/caelestia-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
index 039b73e2dd5e..4b75723ab8fa 100644
--- a/pkgs/by-name/ca/caelestia-cli/package.nix
+++ b/pkgs/by-name/ca/caelestia-cli/package.nix
@@ -20,13 +20,13 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "caelestia-cli";
   __structuredAttrs = true;
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "caelestia-dots";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-cCP6RAEh6JliKFmvtgi97uIG1dH0lIIuDNAdrdX+1U0=";
+    hash = "sha256-71nGzEgBK7lZVjjKC9h1zmVlloZOmSlzn0Q4VoYo6gI=";
   };
 
   pyproject = true;
