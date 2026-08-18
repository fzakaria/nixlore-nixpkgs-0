From: "Ravi Arnan Irianto" <raviarnankeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] psitop: add ravi-arnan as maintainer
Date: Tue, 18 Aug 2026 20:05:31 +0000
Message-ID: <554044.patch.a76349c6dc9d@nixpkgs.nixlore.dev>
In-Reply-To: <554044@nixpkgs.nixlore.dev>
References: <554044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554044/commits/a76349c6dc9da6b4540015c0c8da698e8944c289
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has had no maintainer since #455942. Adopting it as part of
the tracking issue #458096.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ps/psitop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/psitop/package.nix b/pkgs/by-name/ps/psitop/package.nix
index 904c3cb853e9..0370520693ab 100644
--- a/pkgs/by-name/ps/psitop/package.nix
+++ b/pkgs/by-name/ps/psitop/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     description = "Top for /proc/pressure";
     homepage = "https://github.com/jamespwilliams/psitop";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ravi-arnan ];
     mainProgram = "psitop";
   };
 })
