From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] matio: enable tests
Date: Fri, 27 Nov 2026 05:08:05 +0000
Message-ID: <593969.patch.a1fbf083748f@nixpkgs.nixlore.dev>
In-Reply-To: <593969@nixpkgs.nixlore.dev>
References: <593969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593969/commits/a1fbf083748ff48e33a88828404344e377342468
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/matio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
index 445de952b7e6..ea9688f53aea 100644
--- a/pkgs/by-name/ma/matio/package.nix
+++ b/pkgs/by-name/ma/matio/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  doCheck = true;
+
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules {
