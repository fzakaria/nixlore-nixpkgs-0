From: "Tasneem Ahmed" <163424596+xx-Tasneem-Ahmed-xx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modular-services: improve documentation wording for VM test best practices
Date: Thu, 14 May 2026 14:27:08 +0000
Message-ID: <520110.patch.35f7ae14eee5@nixpkgs.nixlore.dev>
In-Reply-To: <520110@nixpkgs.nixlore.dev>
References: <520110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520110/commits/35f7ae14eee505e02a3802b9b9b7a089a9bf11cf
X-GitHub-Login: xx-Tasneem-Ahmed-xx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/README-modular-services.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/README-modular-services.md b/nixos/README-modular-services.md
index dfe1e7fb332e..31d2e0a29eb2 100644
--- a/nixos/README-modular-services.md
+++ b/nixos/README-modular-services.md
@@ -44,7 +44,7 @@ When reviewing a modular service, you should check the following. Details and ra
 
 See the initial [Modular Services PR](https://github.com/NixOS/nixpkgs/pull/372170) for an [example](https://github.com/NixOS/nixpkgs/pull/372170/files#diff-e7fe16489cf3cd08ecc22b2c7896039d407a329b75691c046c95447423b3153f) of a NixOS VM test.
 
-Best practices: keep tests minimal and focused (boot a VM, enable the service, and assert a basic request succeeds). For general guidance, see the [NixOS Tests chapter](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests).
+Best practices: keep tests minimal and focused (boot a VM, enable the service, and assert a basic request succeeds). For general guidance, see the [NixOS Tests chapter](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests)
 
 ### `_class = "service"`
 
