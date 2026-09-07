From: "alvv-z" <77728785+alvv-z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nicotine-plus: set meta.mainProgram
Date: Mon, 07 Sep 2026 20:23:28 +0000
Message-ID: <561015.patch.5eb59af3411a@nixpkgs.nixlore.dev>
In-Reply-To: <561015@nixpkgs.nixlore.dev>
References: <561015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561015/commits/5eb59af3411a82476f79f524ab9ec22a6421f160
X-GitHub-Login: alvv-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nicotine-plus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
index 0537bf623b92..85748cd40eb8 100644
--- a/pkgs/by-name/ni/nicotine-plus/package.nix
+++ b/pkgs/by-name/ni/nicotine-plus/package.nix
@@ -58,6 +58,7 @@ python3Packages.buildPythonApplication {
   doCheck = false;
   meta = {
     description = "Graphical client for the SoulSeek peer-to-peer system";
+    mainProgram = "nicotine";
     longDescription = ''
       Nicotine+ aims to be a pleasant, free and open source (FOSS) alternative
       to the official Soulseek client, providing additional functionality while
