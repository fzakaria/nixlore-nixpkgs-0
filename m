From: "David Dymko" <dymkod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] goreleaser: add ddymko as maintainer
Date: Fri, 06 Nov 2026 00:03:04 +0000
Message-ID: <583824.patch.cb97c46dcc41@nixpkgs.nixlore.dev>
In-Reply-To: <583824@nixpkgs.nixlore.dev>
References: <583824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583824/commits/cb97c46dcc41f2d6c3b0746fbdf024955856dd46
X-GitHub-Login: ddymko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index 89c6b55678dd..00d248421c3b 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -66,6 +66,7 @@ buildGo127Module (finalAttrs: {
       techknowlogick
       caarlos0
       anthr76
+      ddymko
     ];
     license = lib.licenses.mit;
     mainProgram = "goreleaser";
