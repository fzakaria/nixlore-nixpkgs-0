From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/51] paperclip: pin graceful Hermes shutdown fix
Date: Sat, 26 Sep 2026 21:00:35 +0000
Message-ID: <567242.patch.50ebc65576de@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/50ebc65576def02ce4a463b6bdb28d27976f2c89
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advance the immutable draft source to the signed fork commit that waits for live Hermes gateway cancellation during ordinary controller shutdown. Its dependency lockfiles are unchanged; the source hash was verified against the full revision.

Assisted-by: OpenCode (OpenAI gpt-6-sol)
---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index d2e0711a1513..5753947413ee 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "7d4855648ae08dbf8265322969fcf707a9b9090a";
-    hash = "sha256-s0v1FvyQ0sFZ9Ua/1qFr3CGGS6EQLKuSa+z7kAh5aco=";
+    rev = "fa63bab7b4b9eff0181c0b4a1f6712f4d0d53bde";
+    hash = "sha256-49eRwab9M0G3pRYISW/wlTPBQCGWHIcPpmE0YKQocTA=";
   };
   runtimePath = lib.makeBinPath [
     curl
