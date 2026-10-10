From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] monado: enable __structuredAttrs and strictDeps
Date: Sat, 10 Oct 2026 16:45:41 +0000
Message-ID: <572545.patch.b8f91b43f16e@nixpkgs.nixlore.dev>
In-Reply-To: <572545@nixpkgs.nixlore.dev>
References: <572545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572545/commits/b8f91b43f16e43fa4909dde529c9e0d3c8ce2540
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mo/monado/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 4f5cced5162d..fe973359cf30 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -66,6 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "monado";
   version = "25.1.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado";
