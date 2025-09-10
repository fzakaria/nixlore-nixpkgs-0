From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bash: fix usage of `finalAttrs` pattern
Date: Wed, 10 Sep 2025 13:54:15 +0000
Message-ID: <441781.patch.7ac1c1c2036c@nixpkgs.nixlore.dev>
In-Reply-To: <441781@nixpkgs.nixlore.dev>
References: <441781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441781/commits/7ac1c1c2036c51447e4d991de70ca05f0c0c0f2e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue introduced in #435033 in 305c5f1f12a8d20953ffbba1628ef0a52620bf7a
---
 pkgs/shells/bash/5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 0ca4ca768b5d..017edfe2613e 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -278,7 +278,7 @@ lib.warnIf (withDocs != null)
       mainProgram = "bash";
       identifiers.cpeParts =
         let
-          versionSplit = lib.split "p" version;
+          versionSplit = lib.split "p" fa.version;
         in
         {
           vendor = "gnu";
