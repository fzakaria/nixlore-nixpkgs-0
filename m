From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-auditable: RossSmyth adopts
Date: Tue, 04 Nov 2025 16:42:55 +0000
Message-ID: <458523.patch.ef981af9a9a3@nixpkgs.nixlore.dev>
In-Reply-To: <458523@nixpkgs.nixlore.dev>
References: <458523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458523/commits/ef981af9a9a3c5a5f6185d9c274a948cc6f8fd07
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo-auditable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
index 4e253946a456..ea637477cc76 100644
--- a/pkgs/development/compilers/rust/cargo-auditable.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable.nix
@@ -38,7 +38,7 @@ let
         mit # or
         asl20
       ];
-      maintainers = [ ];
+      maintainers = with maintainers; [ RossSmyth ];
       broken = stdenv.hostPlatform != stdenv.buildPlatform;
     };
   };
