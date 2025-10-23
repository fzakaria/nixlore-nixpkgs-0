From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macvim: fix CVE list
Date: Thu, 23 Oct 2025 00:29:16 +0000
Message-ID: <454720.patch.dd54eb56ec9e@nixpkgs.nixlore.dev>
In-Reply-To: <454720@nixpkgs.nixlore.dev>
References: <454720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454720/commits/dd54eb56ec9ec477bffde62fdbe969b52af74b4a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/macvim.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index fcb8a7de920e..81f94de2af13 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -218,19 +218,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Needs updating to a newer MacVim for Python and Ruby version support
     broken = true;
     knownVulnerabilities = [
-      "CVE-2023-46246"
-      "CVE-2023-48231"
-      "CVE-2023-48232"
-      "CVE-2023-48233"
-      "CVE-2023-48234"
-      "CVE-2023-48235"
-      "CVE-2023-48236"
-      "CVE-2023-48237"
-      "CVE-2023-48706"
-      "CVE-2023-5344"
-      "CVE-2023-5441"
-      "CVE-2023-5535"
-      "CVE-2024-22667"
       "CVE-2024-41957"
       "CVE-2024-41965"
       "CVE-2024-43374"
