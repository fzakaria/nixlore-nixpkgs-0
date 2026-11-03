From: "Che-0129" <yuto8664@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-coding-agent: include pi-schema
Date: Tue, 03 Nov 2026 17:25:37 +0000
Message-ID: <582756.patch.4e4184761e4a@nixpkgs.nixlore.dev>
In-Reply-To: <582756@nixpkgs.nixlore.dev>
References: <582756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582756/commits/4e4184761e4a1008d4d856a44bf5f4944991581b
X-GitHub-Login: Che-0129
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index e556dd861db8..00caa2e9a29b 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -81,6 +81,7 @@ buildNpmPackage (finalAttrs: {
               @earendil-works/pi-durable:packages/durable \
               @earendil-works/pi-env:packages/env \
               @earendil-works/pi-mcp:packages/mcp \
+              @earendil-works/pi-schema:packages/schema \
               @earendil-works/pi-telemetry:packages/telemetry \
               @earendil-works/pi-tui:packages/tui; do
       IFS=: read -r pkg src <<< "$ws"
