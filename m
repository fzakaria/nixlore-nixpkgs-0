From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] babelfish: use `__structuredAttrs`
Date: Sun, 19 Jul 2026 18:50:03 +0000
Message-ID: <543585.patch.49667fcad67a@nixpkgs.nixlore.dev>
In-Reply-To: <543585@nixpkgs.nixlore.dev>
References: <543585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543585/commits/49667fcad67aa1293bd530e1714f464c1bb6d36c
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/babelfish.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
index 3c36a8dc40c7..640c45e9e223 100644
--- a/pkgs/shells/fish/babelfish.nix
+++ b/pkgs/shells/fish/babelfish.nix
@@ -16,6 +16,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-HY9ejLfT6gj3vUMSzbNZ4QlpB+liigTtNDBNWCy8X38=";
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Translate bash scripts to fish";
     mainProgram = "babelfish";
