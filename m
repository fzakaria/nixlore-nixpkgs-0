From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] goreleaser: add anthr76 to maintainers
Date: Thu, 05 Nov 2026 00:41:01 +0000
Message-ID: <583397.patch.53ddc81dc7b2@nixpkgs.nixlore.dev>
In-Reply-To: <583397@nixpkgs.nixlore.dev>
References: <583397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583397/commits/53ddc81dc7b290cbf40d800fe45b05ed099bcb48
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <hello@anthonyrabbito.com>
---
 pkgs/by-name/go/goreleaser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index be759b9593b9..98641ac26191 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -65,6 +65,7 @@ buildGo127Module (finalAttrs: {
       sarcasticadmin
       techknowlogick
       caarlos0
+      anthr76
     ];
     license = lib.licenses.mit;
     mainProgram = "goreleaser";
