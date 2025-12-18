From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usync: update src.rev and src.hash
Date: Thu, 18 Dec 2025 23:52:23 +0000
Message-ID: <472222.patch.74d77c2e1960@nixpkgs.nixlore.dev>
In-Reply-To: <472222@nixpkgs.nixlore.dev>
References: <472222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472222/commits/74d77c2e1960b5d7a9a3128a7c65da25fde7ab80
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/us/usync/package.nix b/pkgs/by-name/us/usync/package.nix
index 977941a39c70..af5c121cc6af 100644
--- a/pkgs/by-name/us/usync/package.nix
+++ b/pkgs/by-name/us/usync/package.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "ebzzry";
     repo = "usync";
-    rev = "99f11b0c196a81843f55ca3456abcb85149b6d51";
-    sha256 = "16i1q8f0jmfd43rb8d70l2b383vr5ib4kh7iq3yd345q7xjz9c2j";
+    rev = "2d6003afceeccb73114caa25f84e48b300430f0c";
+    hash = "sha256-UrD0ZT+4kNH8wPHASVYseQ80lqDgNLTyIM1VCRzCIZo=";
   };
 
   installPhase = ''
