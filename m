From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.stream-inflate: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:53 +0000
Message-ID: <572961.patch.61a2262d62b3@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/61a2262d62b38481001e48663115560604256e06
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stream-inflate/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stream-inflate/default.nix b/pkgs/development/python-modules/stream-inflate/default.nix
index 15316e5c8d19..aece06bd0d1c 100644
--- a/pkgs/development/python-modules/stream-inflate/default.nix
+++ b/pkgs/development/python-modules/stream-inflate/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.0.43";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "michalc";
     repo = "stream-inflate";
