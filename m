From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosswords: Enable structured attributes and strict dependencies
Date: Sat, 24 Oct 2026 19:07:36 +0000
Message-ID: <578436.patch.986d9011f68e@nixpkgs.nixlore.dev>
In-Reply-To: <578436@nixpkgs.nixlore.dev>
References: <578436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578436/commits/986d9011f68eb7e1541be1fa2b4131bcda5c9f73
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosswords/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
index 4e6e0b6fddda..abd1b225d4de 100644
--- a/pkgs/by-name/cr/crosswords/package.nix
+++ b/pkgs/by-name/cr/crosswords/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "crosswords";
   version = "0.3.18.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "jrb";
