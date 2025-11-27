From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-darcs: fix flag --repo
Date: Thu, 27 Nov 2025 19:47:40 +0000
Message-ID: <465723.patch.284d061078bb@nixpkgs.nixlore.dev>
In-Reply-To: <465723@nixpkgs.nixlore.dev>
References: <465723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465723/commits/284d061078bbfdf66c2d1c70512afe9bb3cd2437
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdarcs/nix-prefetch-darcs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
index 9f169238d073..5277dc367ca3 100755
--- a/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
+++ b/pkgs/build-support/fetchdarcs/nix-prefetch-darcs
@@ -30,7 +30,7 @@ while [ $# -gt 0 ]; do
 		  quiet=1; shift 1 ;;
 		--name)
 			name="$2"; shift 2 ;;
-		--repository)
+		--repo)
 			repository="$2"; shift 2 ;;
 		--tag)
 			tag="$2"; shift 2 ;;
