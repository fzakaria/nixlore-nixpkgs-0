From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-review: enable __structuredAttrs
Date: Sat, 16 May 2026 08:19:04 +0000
Message-ID: <520753.patch.8fb2ea52416e@nixpkgs.nixlore.dev>
In-Reply-To: <520753@nixpkgs.nixlore.dev>
References: <520753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520753/commits/8fb2ea52416e4aa1fbe828e4f3cf100d51f0569d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nixpkgs-review/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixpkgs-review/package.nix b/pkgs/by-name/ni/nixpkgs-review/package.nix
index f0aa8faf6ce9..ff037e9b7549 100644
--- a/pkgs/by-name/ni/nixpkgs-review/package.nix
+++ b/pkgs/by-name/ni/nixpkgs-review/package.nix
@@ -26,6 +26,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "3.8.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nixpkgs-review";
