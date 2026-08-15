From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] imapdedup: set strictDeps & __structuredAttrs
Date: Sat, 15 Aug 2026 04:57:38 +0000
Message-ID: <552885.patch.8504e5e5946e@nixpkgs.nixlore.dev>
In-Reply-To: <552885@nixpkgs.nixlore.dev>
References: <552885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552885/commits/8504e5e5946ed6bd7870025070cdf86fdddfbed9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapdedup/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/im/imapdedup/package.nix b/pkgs/by-name/im/imapdedup/package.nix
index e49b67d481a3..9ba9367dbab2 100644
--- a/pkgs/by-name/im/imapdedup/package.nix
+++ b/pkgs/by-name/im/imapdedup/package.nix
@@ -8,6 +8,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "1.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "quentinsf";
     repo = "IMAPdedup";
