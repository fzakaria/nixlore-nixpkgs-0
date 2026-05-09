From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ao3downloader: clarify license
Date: Sat, 09 May 2026 07:33:39 +0000
Message-ID: <518298.patch.cc00ff02a326@nixpkgs.nixlore.dev>
In-Reply-To: <518298@nixpkgs.nixlore.dev>
References: <518298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518298/commits/cc00ff02a326510f20124424041ec78669a3f47e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nianeyna/ao3downloader/blob/v2026.4.9/pyproject.toml#L6
---
 pkgs/by-name/ao/ao3downloader/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
index ea655ebb1722..beacf3435d68 100644
--- a/pkgs/by-name/ao/ao3downloader/package.nix
+++ b/pkgs/by-name/ao/ao3downloader/package.nix
@@ -50,7 +50,7 @@ python312Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/nianeyna/ao3downloader/releases/tag/v${finalAttrs.version}";
     mainProgram = "ao3downloader";
     homepage = "https://nianeyna.dev/ao3downloader";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.samasaur ];
   };
 })
