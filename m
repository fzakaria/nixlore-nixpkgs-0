From: "mihakrumpestar" <70652456+mihakrumpestar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] panix: fix linter error
Date: Fri, 29 May 2026 09:12:37 +0000
Message-ID: <525489.patch.2b12af3ed9e3@nixpkgs.nixlore.dev>
In-Reply-To: <525489@nixpkgs.nixlore.dev>
References: <525489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525489/commits/2b12af3ed9e3aeb9aa97fa4b0e00b78fa142edb3
X-GitHub-Login: mihakrumpestar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/panix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/panix/package.nix b/pkgs/by-name/pa/panix/package.nix
index c89ad9e11dfb..51456c1f0216 100644
--- a/pkgs/by-name/pa/panix/package.nix
+++ b/pkgs/by-name/pa/panix/package.nix
@@ -8,6 +8,8 @@ buildGoModule rec {
   pname = "panix";
   version = "0.7.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "mihakrumpestar";
     repo = "panix";
