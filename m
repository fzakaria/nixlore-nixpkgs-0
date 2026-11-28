From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpf-linker: enable structuredAttrs
Date: Sat, 28 Nov 2026 14:48:59 +0000
Message-ID: <594591.patch.e4f925bb2be9@nixpkgs.nixlore.dev>
In-Reply-To: <594591@nixpkgs.nixlore.dev>
References: <594591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594591/commits/e4f925bb2be9db7ad17c2b7f80afba8c7de24019
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpf-linker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
index 9c133b86e326..5ed42f9476f7 100644
--- a/pkgs/by-name/bp/bpf-linker/package.nix
+++ b/pkgs/by-name/bp/bpf-linker/package.nix
@@ -15,6 +15,8 @@ rustPlatform.buildRustPackage rec {
   pname = "bpf-linker";
   version = "0.13.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "aya-rs";
     repo = "bpf-linker";
