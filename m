From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libre-bodoni: structuredAttrs, strictDeps
Date: Mon, 22 Jun 2026 22:29:14 +0000
Message-ID: <534408.patch.04bac98c314f@nixpkgs.nixlore.dev>
In-Reply-To: <534408@nixpkgs.nixlore.dev>
References: <534408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534408/commits/04bac98c314f596f0ec74a9377eb2a8014ca6fdd
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-bodoni/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libre-bodoni/package.nix b/pkgs/by-name/li/libre-bodoni/package.nix
index 04529fd86bf6..068f5fdce3e5 100644
--- a/pkgs/by-name/li/libre-bodoni/package.nix
+++ b/pkgs/by-name/li/libre-bodoni/package.nix
@@ -16,6 +16,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "Libre-Bodoni";
