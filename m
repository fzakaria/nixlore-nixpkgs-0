From: "SandWood Jones" <sandwoodjones@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trashy: added manpage
Date: Thu, 16 Oct 2025 16:09:04 +0000
Message-ID: <452638.patch.7247f9f4ce60@nixpkgs.nixlore.dev>
In-Reply-To: <452638@nixpkgs.nixlore.dev>
References: <452638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452638/commits/7247f9f4ce60b519175d2364a9ea75e085594551
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trashy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/trashy/package.nix b/pkgs/by-name/tr/trashy/package.nix
index 372878772b22..29f0bf8cc70b 100644
--- a/pkgs/by-name/tr/trashy/package.nix
+++ b/pkgs/by-name/tr/trashy/package.nix
@@ -24,6 +24,8 @@ rustPlatform.buildRustPackage rec {
       --bash <($out/bin/trash completions bash) \
       --fish <($out/bin/trash completions fish) \
       --zsh <($out/bin/trash completions zsh) \
+
+    installManPage --name trashy.1 <($out/bin/trash manpage)
   '';
 
   meta = {
