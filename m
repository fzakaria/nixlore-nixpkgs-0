From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] imapdedup: add meta.changelog
Date: Sat, 15 Aug 2026 04:57:37 +0000
Message-ID: <552885.patch.5c0df67f180c@nixpkgs.nixlore.dev>
In-Reply-To: <552885@nixpkgs.nixlore.dev>
References: <552885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552885/commits/5c0df67f180cba2287a092afc74cce0849ab5eab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapdedup/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imapdedup/package.nix b/pkgs/by-name/im/imapdedup/package.nix
index 0a9d3426cd6e..e49b67d481a3 100644
--- a/pkgs/by-name/im/imapdedup/package.nix
+++ b/pkgs/by-name/im/imapdedup/package.nix
@@ -26,6 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/quentinsf/IMAPdedup";
     maintainers = with lib.maintainers; [ sigmanificient ];
     license = lib.licenses.gpl2Only;
+    changelog = "https://github.com/quentinsf/IMAPdedup/blob/${finalAttrs.version}/CHANGELOG.md";
     mainProgram = "imapdedup";
   };
 })
