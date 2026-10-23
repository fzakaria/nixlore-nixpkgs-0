From: "0x4bs3nt" <hi@4bs3nt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] t3code: add 0x4bs3nt as maintainer
Date: Fri, 23 Oct 2026 13:20:29 +0000
Message-ID: <577858.patch.4780836756a6@nixpkgs.nixlore.dev>
In-Reply-To: <577858@nixpkgs.nixlore.dev>
References: <577858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577858/commits/4780836756a628fec97f91018070af8f50d08f32
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3code/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index d9a8f2fa9d27..a4c342c8cd8b 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -238,6 +238,7 @@ stdenv.mkDerivation (
       changelog = "https://github.com/pingdotgg/t3code/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [
+        _0x4bs3nt
         iamanaws
         qweered
       ];
