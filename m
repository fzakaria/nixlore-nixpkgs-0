From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] klog-rs: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:34 +0000
Message-ID: <581957.patch.736b1e7346c2@nixpkgs.nixlore.dev>
In-Reply-To: <581957@nixpkgs.nixlore.dev>
References: <581957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581957/commits/736b1e7346c2becd4751f7f26d07e29fa21de946
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klog-rs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/kl/klog-rs/package.nix b/pkgs/by-name/kl/klog-rs/package.nix
index 1dc5bde22e3a..f3f753244af6 100644
--- a/pkgs/by-name/kl/klog-rs/package.nix
+++ b/pkgs/by-name/kl/klog-rs/package.nix
@@ -38,6 +38,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "klog";
     maintainers = with lib.maintainers; [ tobifroe ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
