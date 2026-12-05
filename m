From: "Jonathan Zeppettini" <jz@jz.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gflex: enable __structuredAttrs
Date: Sat, 05 Dec 2026 09:20:32 +0000
Message-ID: <597861.patch.be85f5a10d28@nixpkgs.nixlore.dev>
In-Reply-To: <597861@nixpkgs.nixlore.dev>
References: <597861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597861/commits/be85f5a10d2866c40825bb6b10bb7f7e311e4bd7
X-GitHub-Login: jzbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gflex/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gf/gflex/package.nix b/pkgs/by-name/gf/gflex/package.nix
index 37314d01a790..577c3558b933 100644
--- a/pkgs/by-name/gf/gflex/package.nix
+++ b/pkgs/by-name/gf/gflex/package.nix
@@ -12,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "gflex";
   version = "0.4.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jzbz";
     repo = "gflex";
