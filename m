From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/buffyboard: postmarketos -> nura
Date: Fri, 30 Oct 2026 10:27:58 +0000
Message-ID: <580913.patch.82dbe7d6c3f6@nixpkgs.nixlore.dev>
In-Reply-To: <580913@nixpkgs.nixlore.dev>
References: <580913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580913/commits/82dbe7d6c3f68435db62f0ce1a782d2ceaaacf5f
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/buffyboard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/buffyboard.nix b/nixos/modules/services/hardware/buffyboard.nix
index 525d5cac2f1f..545e72edc8da 100644
--- a/nixos/modules/services/hardware/buffyboard.nix
+++ b/nixos/modules/services/hardware/buffyboard.nix
@@ -55,7 +55,7 @@ in
           By default, this is generated from whatever you've set in `settings`.
           If specified manually, then `settings` is ignored.
 
-          For an example config file see [here](https://gitlab.postmarketos.org/postmarketOS/buffybox/-/blob/master/buffyboard/buffyboard.conf)
+          For an example config file see [here](https://gitlab.nura.eco/nura/buffybox/-/blob/main/buffyboard/buffyboard.conf)
         '';
       };
 
