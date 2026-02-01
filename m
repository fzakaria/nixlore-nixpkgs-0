From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oqs-provider: set pname
Date: Sun, 01 Feb 2026 01:28:07 +0000
Message-ID: <485797.patch.002adcf80c69@nixpkgs.nixlore.dev>
In-Reply-To: <485797@nixpkgs.nixlore.dev>
References: <485797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485797/commits/002adcf80c699a7b001c42e79df70ce5cae49307
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oq/oqs-provider/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
index 9ac36e32768e..fd9f514b4a57 100644
--- a/pkgs/by-name/oq/oqs-provider/package.nix
+++ b/pkgs/by-name/oq/oqs-provider/package.nix
@@ -8,7 +8,7 @@
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "oqs-provider";
+  pname = "oqs-provider";
   version = "0.10.0";
 
   src = fetchFromGitHub {
