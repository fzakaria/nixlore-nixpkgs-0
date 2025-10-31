From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-container-registry: set `meta.mainProgram`
Date: Fri, 31 Oct 2025 09:59:48 +0000
Message-ID: <457199.patch.f4c393066fab@nixpkgs.nixlore.dev>
In-Reply-To: <457199@nixpkgs.nixlore.dev>
References: <457199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457199/commits/f4c393066fab5bbb9b84af673273acdf592ffcc1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-container-registry/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitlab-container-registry/package.nix b/pkgs/by-name/gi/gitlab-container-registry/package.nix
index a460c4c5de58..b21069e3614f 100644
--- a/pkgs/by-name/gi/gitlab-container-registry/package.nix
+++ b/pkgs/by-name/gi/gitlab-container-registry/package.nix
@@ -42,5 +42,6 @@ buildGo124Module rec {
       cyberus
     ];
     platforms = platforms.unix;
+    mainProgram = "registry";
   };
 }
