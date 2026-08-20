From: "mtnash" <git@mtna.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] discourse: 2026.7.0 -> 2026.7.1
Date: Thu, 20 Aug 2026 03:34:00 +0000
Message-ID: <554572.patch.740a6eb288c7@nixpkgs.nixlore.dev>
In-Reply-To: <554572@nixpkgs.nixlore.dev>
References: <554572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554572/commits/740a6eb288c7174c99825bcfbedc5daff42c5a65
X-GitHub-Login: ducks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

extremely minor update, only changed version and hash

(cherry picked from commit 7191c8573c036c73af0193ed94ec60ca2e95666e)
Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/servers/web-apps/discourse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index d4a84a5ec3d2..d9102d56d003 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -54,13 +54,13 @@
 }:
 
 let
-  version = "2026.7.0";
+  version = "2026.7.1";
 
   src = fetchFromGitHub {
     owner = "discourse";
     repo = "discourse";
     rev = "v${version}";
-    sha256 = "sha256-rp1s/8bCWsDc0Z0Ia6NysL6byAD/sTQmEHHXwN3uUkE=";
+    sha256 = "sha256-sGygaOCygtDVjg8uBGdDVaRouUKib8aAukaBAY8aQ9w=";
   };
 
   pnpm = pnpm_10;
