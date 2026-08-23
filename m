From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] katana: add __structuredAttrs
Date: Sun, 23 Aug 2026 08:41:58 +0000
Message-ID: <555678.patch.2b10432a11ef@nixpkgs.nixlore.dev>
In-Reply-To: <555678@nixpkgs.nixlore.dev>
References: <555678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555678/commits/2b10432a11efb327438ddea952567eee0cbc06ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add __structuredAttrs to katana package definition
---
 pkgs/by-name/ka/katana/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/katana/package.nix b/pkgs/by-name/ka/katana/package.nix
index 7c077cbc0178..8bd1067c5a2d 100644
--- a/pkgs/by-name/ka/katana/package.nix
+++ b/pkgs/by-name/ka/katana/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "katana";
   version = "1.7.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "katana";
