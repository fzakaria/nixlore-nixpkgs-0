From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] forgejo: tebriel added to maintainers
Date: Tue, 02 Sep 2025 23:09:34 +0000
Message-ID: <439739.patch.319b8175017f@nixpkgs.nixlore.dev>
In-Reply-To: <439739@nixpkgs.nixlore.dev>
References: <439739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439739/commits/319b8175017f4a1c2ba408680b693f4d01d5b570
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 1aacb193be16..dcb4019fbf8e 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -199,6 +199,7 @@ buildGoModule rec {
       adamcstephens
       marie
       pyrox0
+      tebriel
     ];
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "gitea";
