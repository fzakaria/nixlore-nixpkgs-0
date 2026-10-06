From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.4.1 -> 1.5.0
Date: Tue, 06 Oct 2026 18:07:08 +0000
Message-ID: <570102.c6022428250@nixpkgs.nixlore.dev>
In-Reply-To: <570102@nixpkgs.nixlore.dev>
References: <570102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570102#issuecomment-6022428250
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddogfoodd 

I used this patch to set an animation, and then ran `nix-build -A nixosTests.ly.driverInteractive`. You then need to do `./result/bin/nixos-test-drive` and then `machine.start()`.

```diff
diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
index 2d9303308001..b8862cf5e145 100644
--- a/nixos/tests/ly.nix
+++ b/nixos/tests/ly.nix
@@ -8,6 +8,7 @@ let
       settings = {
         load = false;
         save = false;
+        animation = "colormix";
       };
     };
   };
```
