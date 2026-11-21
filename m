From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html2pdf: 0.9.1 -> 0.10.1
Date: Sat, 21 Nov 2026 19:30:46 +0000
Message-ID: <591433.patch.79e09991ca30@nixpkgs.nixlore.dev>
In-Reply-To: <591433@nixpkgs.nixlore.dev>
References: <591433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591433/commits/79e09991ca3059906783a884699ebeafa1688102
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html2pdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/html2pdf/package.nix b/pkgs/by-name/ht/html2pdf/package.nix
index 9f0ce4a3a58a..6f59161c3ab8 100644
--- a/pkgs/by-name/ht/html2pdf/package.nix
+++ b/pkgs/by-name/ht/html2pdf/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "html2pdf";
-  version = "0.9.1";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "ilaborie";
     repo = "html2pdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oWdRsataxxC9JDal+jnLJMWmtbEIb2PnPEQ1IPZhFu0=";
+    hash = "sha256-NKT4IflP2LWt8b4Y+1F0a509VTtmuIqP9Da6fyp1oMk=";
   };
 
-  cargoHash = "sha256-f/wYPuUq2YOC9QOIvwdkIQCTcGTureSdQ9M9mbXtbSY=";
+  cargoHash = "sha256-4/i67E9HCFD5VbGiEu+9JCzIR0d73InjZHUJdXfU8+4=";
 
   # Avoiding "rustfmt not found" error in auto_generate_cdp.
   # ref: https://github.com/mdrokz/auto_generate_cdp/pull/8
