From: "Oliver Kopp" <kopp.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wechsel: enable __structuredAttrs
Date: Tue, 28 Jul 2026 13:13:59 +0000
Message-ID: <546685.patch.2457160f8f10@nixpkgs.nixlore.dev>
In-Reply-To: <546685@nixpkgs.nixlore.dev>
References: <546685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546685/commits/2457160f8f10ccefc9d34e4c69b87ca662382a47
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for new packages by nixpkgs-vet (NPV-166).

Assisted-by: Claude Fable 5 <noreply@anthropic.com>
---
 pkgs/by-name/we/wechsel/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/we/wechsel/package.nix b/pkgs/by-name/we/wechsel/package.nix
index 8cd4eb2f7c59..da6895888616 100644
--- a/pkgs/by-name/we/wechsel/package.nix
+++ b/pkgs/by-name/we/wechsel/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wechsel";
   version = "0.2.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "JustSomeRandomUsername";
     repo = "wechsel";
