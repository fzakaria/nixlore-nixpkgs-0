From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] peakperf: enable strictDeps, __structuredAttrs
Date: Sat, 28 Nov 2026 19:45:04 +0000
Message-ID: <594689.patch.425a796bb965@nixpkgs.nixlore.dev>
In-Reply-To: <594689@nixpkgs.nixlore.dev>
References: <594689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594689/commits/425a796bb96513ebcf9ce3f7c37d06695c7eefd3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pe/peakperf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pe/peakperf/package.nix b/pkgs/by-name/pe/peakperf/package.nix
index 19a2e76a50da..caf3317728a6 100644
--- a/pkgs/by-name/pe/peakperf/package.nix
+++ b/pkgs/by-name/pe/peakperf/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "peakperf";
   version = "1.17-unstable-2024-10-07";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Dr-Noob";
     repo = "peakperf";
