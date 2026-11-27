From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: enable structuredAttrs
Date: Fri, 27 Nov 2026 23:07:50 +0000
Message-ID: <594376.patch.c647044ed91a@nixpkgs.nixlore.dev>
In-Reply-To: <594376@nixpkgs.nixlore.dev>
References: <594376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594376/commits/c647044ed91a34b335448a9dc74a0d79d13a9f31
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 3bdb5424dbfc..18c2e72d17b5 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -20,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "doc"
   ];
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jj-vcs";
     repo = "jj";
