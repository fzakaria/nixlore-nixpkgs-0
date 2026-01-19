From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n2n: disable nixpkgs-update
Date: Mon, 19 Jan 2026 03:20:43 +0000
Message-ID: <481513.patch.01484715194c@nixpkgs.nixlore.dev>
In-Reply-To: <481513@nixpkgs.nixlore.dev>
References: <481513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481513/commits/01484715194c07ef46fb0bdba3a0ab0e96e234fb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prevent the bot from updating to a pre-release tag
---
 pkgs/by-name/n2/n2n/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/n2/n2n/package.nix b/pkgs/by-name/n2/n2n/package.nix
index bfd41e8a1800..a6f7af4322bd 100644
--- a/pkgs/by-name/n2/n2n/package.nix
+++ b/pkgs/by-name/n2/n2n/package.nix
@@ -10,6 +10,7 @@
 stdenv.mkDerivation rec {
   pname = "n2n";
   version = "3.0";
+  # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "ntop";
