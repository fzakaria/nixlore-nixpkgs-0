From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asyncpraw: enable structuredAttrs
Date: Fri, 21 Aug 2026 01:50:49 +0000
Message-ID: <554895.patch.1c8898ddf786@nixpkgs.nixlore.dev>
In-Reply-To: <554895@nixpkgs.nixlore.dev>
References: <554895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554895/commits/1c8898ddf786b677418807a21e10f0b828169b79
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/asyncpraw/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asyncpraw/default.nix b/pkgs/development/python-modules/asyncpraw/default.nix
index 3debc38a4415..b38d8d397589 100644
--- a/pkgs/development/python-modules/asyncpraw/default.nix
+++ b/pkgs/development/python-modules/asyncpraw/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage (finalAttrs: {
   version = "8.0.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "praw-dev";
     repo = "asyncpraw";
