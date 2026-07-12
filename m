From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gittuf: remove stale sandbox gendoc binary
Date: Sun, 12 Jul 2026 18:14:59 +0000
Message-ID: <541131.patch.785805e713e6@nixpkgs.nixlore.dev>
In-Reply-To: <541131@nixpkgs.nixlore.dev>
References: <541131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541131/commits/785805e713e6a7ec72b1fdab81367e69acc81806
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 1e179f89a6b50d47a5f6fb417230ad3dd5d571c5)
---
 pkgs/by-name/gi/gittuf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
index b963b8db8bb4..2e58fb86b8e7 100644
--- a/pkgs/by-name/gi/gittuf/package.nix
+++ b/pkgs/by-name/gi/gittuf/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     "-skip=TestSSH"
   ];
 
-  postInstall = "rm $out/bin/cli"; # remove gendoc cli binary
+  postInstall = "rm $out/bin/cli $out/bin/sandbox"; # remove gendoc helper binaries
 
   meta = {
     changelog = "https://github.com/gittuf/gittuf/blob/v${finalAttrs.version}/CHANGELOG.md";
