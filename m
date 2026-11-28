From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatgpt: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:14 +0000
Message-ID: <594478.patch.aabff99da743@nixpkgs.nixlore.dev>
In-Reply-To: <594478@nixpkgs.nixlore.dev>
References: <594478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594478/commits/aabff99da743efec16fec8f0cdd01feb00cc4d5d
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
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
