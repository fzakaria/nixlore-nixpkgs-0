From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] converged-security-suite: Enable strictDeps and __structuredAttrs
Date: Sun, 02 Aug 2026 03:07:06 +0000
Message-ID: <548300.patch.e51e37af0951@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/e51e37af09512f4f762138174e5441a9d0fe4a65
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/co/converged-security-suite/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
index 4bac4109dd3c..402989797831 100644
--- a/pkgs/by-name/co/converged-security-suite/package.nix
+++ b/pkgs/by-name/co/converged-security-suite/package.nix
@@ -9,6 +9,9 @@ buildGoModule (finalAttrs: {
 
   version = "2.8.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "9elements";
     repo = "converged-security-suite";
