From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weather: Move wrapPython from nativeBuildInputs to buildInputs
Date: Fri, 16 Jan 2026 07:10:14 +0000
Message-ID: <480617.patch.02ba45a28121@nixpkgs.nixlore.dev>
In-Reply-To: <480617@nixpkgs.nixlore.dev>
References: <480617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480617/commits/02ba45a281218ae7a902d00dfc04478ac5d9f884
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/we/weather/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/we/weather/package.nix b/pkgs/by-name/we/weather/package.nix
index bcb6e32a76b2..45caed28d1c6 100644
--- a/pkgs/by-name/we/weather/package.nix
+++ b/pkgs/by-name/we/weather/package.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     installShellFiles
+  ];
+
+  buildInputs = [
     python3.pkgs.wrapPython
   ];
 
