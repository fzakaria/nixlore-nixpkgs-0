From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nix-update: add figsoda to maintainers
Date: Tue, 10 Feb 2026 21:37:29 +0000
Message-ID: <489217.patch.58c4e2fdc426@nixpkgs.nixlore.dev>
In-Reply-To: <489217@nixpkgs.nixlore.dev>
References: <489217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489217/commits/58c4e2fdc426b9fff53477eaa9e6225e67807f0b
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-update/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index 8fc1c0702587..5d24ca971e50 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -52,6 +52,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/Mic92/nix-update/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      figsoda
       mdaniels5757
       mic92
     ];
