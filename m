From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ngn-k: re-enable tests
Date: Tue, 10 Mar 2026 01:30:07 +0000
Message-ID: <498414.patch.a0ccfca3e3e0@nixpkgs.nixlore.dev>
In-Reply-To: <498414@nixpkgs.nixlore.dev>
References: <498414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498414/commits/a0ccfca3e3e06d83a9a60cf270a4b0cd0cc29ff4
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were accidentally disabled in abf4d32d74782fe0cacaf3003d0f2b7357dc21a0.
---
 pkgs/by-name/ng/ngn-k/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index b6e52bcafff1..92ab2e867624 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation {
     "libk.so"
   ];
   checkTarget = "t";
+  doCheck = true;
 
   outputs = [
     "out"
