From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] trivy: 0.71.0 -> 0.71.1
Date: Thu, 11 Jun 2026 15:50:34 +0000
Message-ID: <530772.patch.9ed4f41b617d@nixpkgs.nixlore.dev>
In-Reply-To: <530772@nixpkgs.nixlore.dev>
References: <530772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530772/commits/9ed4f41b617d90b521a41298ee8549d644da1f3e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aquasecurity/trivy/compare/v0.71.0...v0.71.1

Changelog: https://github.com/aquasecurity/trivy/releases/tag/v0.71.1
(cherry picked from commit 872982f894e4f47289cab6ad35e123060b802f8a)
---
 pkgs/by-name/tr/trivy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trivy/package.nix b/pkgs/by-name/tr/trivy/package.nix
index e5a6a88f7410..7ce81a621dac 100644
--- a/pkgs/by-name/tr/trivy/package.nix
+++ b/pkgs/by-name/tr/trivy/package.nix
@@ -17,13 +17,13 @@ buildGoModule (finalAttrs: {
   # that the signs present then are not present now.
   # Finally, weigh the risk of a compromised release against the expected
   # benefit of the update, and consider the possibility of not updating.
-  version = "0.71.0"; # Did you read the comment?
+  version = "0.71.1"; # Did you read the comment?
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
     repo = "trivy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wlvG8iGPBbHV66SOT0zek2VN1QawksVQwM9LSEItzh4=";
+    hash = "sha256-4/fEc+71i5+biOtywFkwePvKoZkWK1yBWZa/Wg58E5U=";
   };
 
   # Hash mismatch on across Linux and Darwin
