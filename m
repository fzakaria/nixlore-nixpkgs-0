From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] grayjay: add pandapip1 to maintainers
Date: Fri, 24 Jul 2026 22:53:35 +0000
Message-ID: <545422.patch.27924af3bc8c@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422/commits/27924af3bc8cfbde55753d807e97c6df3ded15e3
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 1de247f231af..9b740152f732 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -206,6 +206,7 @@ buildDotnetModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       kruziikrel13
       samfundev
+      pandapip1
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "Grayjay";
