From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mkGoDerivation: install PATENTS file
Date: Mon, 09 Nov 2026 16:52:03 +0000
Message-ID: <585575.patch.06c4bb80e858@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/06c4bb80e858e56d1cd5f989c3667dbbf6967b9b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109165203.UxSvQL3nEkwhPWWHpPq7prjpLY9gMeIqhSd2tEB_ToI@z>

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/compilers/go/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index 22a78cd7e48f..b143df7dc23d 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -170,7 +170,7 @@ lib.extendMkDerivation {
       installPhase = ''
         runHook preInstall
         mkdir -p $out/share/go
-        cp -a bin pkg src lib misc api doc go.env VERSION LICENSE $out/share/go
+        cp -a bin pkg src lib misc api doc go.env VERSION LICENSE PATENTS $out/share/go
         mkdir -p $out/bin
         ln -s $out/share/go/bin/* $out/bin
         runHook postInstall
