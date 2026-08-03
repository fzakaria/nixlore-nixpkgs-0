From: "SeqBra" <ignorethis@ally.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libportal: 0.9.1 -> 0.10.0 - #548917
Date: Mon, 03 Aug 2026 20:12:01 +0000
Message-ID: <548917.patch.048493da4269@nixpkgs.nixlore.dev>
In-Reply-To: <548917@nixpkgs.nixlore.dev>
References: <548917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548917/commits/048493da4269fd0459d06062cc148232c510f27c
X-GitHub-Login: SeqBra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libportal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libportal/package.nix b/pkgs/by-name/li/libportal/package.nix
index 9b95a024f901..5e1d076af6b8 100644
--- a/pkgs/by-name/li/libportal/package.nix
+++ b/pkgs/by-name/li/libportal/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "libportal";
     rev = finalAttrs.version;
     sha256 = "sha256-vU3jnHxCvxZMSJOh5hzkCB8uuE0NnbnZM7+eQ6a5+oI=";
-};
+  };
 
   depsBuildBuild = [
     pkg-config
