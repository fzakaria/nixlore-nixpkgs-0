From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chatgpt: add meta.mainDarwinApp
Date: Mon, 07 Dec 2026 02:44:35 +0000
Message-ID: <598565.patch.25b178651d22@nixpkgs.nixlore.dev>
In-Reply-To: <598565@nixpkgs.nixlore.dev>
References: <598565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598565/commits/25b178651d229704a924d17909e34e014586db77
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
(cherry picked from commit aabff99da743efec16fec8f0cdd01feb00cc4d5d)
---
 pkgs/by-name/ch/chatgpt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
index 6237a46a67e0..9adca9ac1cbe 100644
--- a/pkgs/by-name/ch/chatgpt/package.nix
+++ b/pkgs/by-name/ch/chatgpt/package.nix
@@ -325,5 +325,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.attrNames finalAttrs.passthru.sources;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = if isDarwin then "ChatGPT" else "chatgpt";
+    mainDarwinApp = "ChatGPT.app";
   };
 })
