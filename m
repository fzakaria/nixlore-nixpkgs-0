From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] iotools: Enable strictDeps
Date: Sun, 02 Aug 2026 03:06:56 +0000
Message-ID: <548300.patch.ec2fe82d85d9@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/ec2fe82d85d93bd5e5146e77ba1ad398b08277b1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/io/iotools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/io/iotools/package.nix b/pkgs/by-name/io/iotools/package.nix
index b85a48fbd56f..13f1d77953c4 100644
--- a/pkgs/by-name/io/iotools/package.nix
+++ b/pkgs/by-name/io/iotools/package.nix
@@ -8,6 +8,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "iotools";
   version = "1.6-unstable-2017-12-11";
 
+  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
