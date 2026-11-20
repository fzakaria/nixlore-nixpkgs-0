From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/38] acorns: enable structuredAttrs
Date: Fri, 20 Nov 2026 18:46:35 +0000
Message-ID: <590958.patch.deb9f4422572@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/deb9f4422572bc664ba02d4871d06f502bb7ead9
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/ac/acorns/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ac/acorns/package.nix b/pkgs/by-name/ac/acorns/package.nix
index 5fdc747c3f4c..2a3789c40960 100644
--- a/pkgs/by-name/ac/acorns/package.nix
+++ b/pkgs/by-name/ac/acorns/package.nix
@@ -8,6 +8,8 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "acorns";
   version = "1.2.2";
 
