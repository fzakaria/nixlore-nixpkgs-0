From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/styleguide: Explain when to capitalize variables
Date: Thu, 15 Oct 2026 13:11:47 +0000
Message-ID: <574450.patch.b56d6d5eee0f@nixpkgs.nixlore.dev>
In-Reply-To: <574450@nixpkgs.nixlore.dev>
References: <574450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574450/commits/b56d6d5eee0f165b027366177c3e7b4b2f5eefb7
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-exported variables are by convention lowercase.
---
 doc/styleguide.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/styleguide.md b/doc/styleguide.md
index aa8d0bf66f2b..6b5e2215205e 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -172,7 +172,9 @@ Users learn the NixOS module system by seeing patterns first.
 
 - Abbreviate keys like `ssh-ed25519 AAAAC3NzaC…`
 - Abbreviate IP addresses like `192.168.XXX.XXX`
-- Variables are capitalized and start with `$`, e.g. `$YOUR_HOSTNAME`
+- Variables start with `$`, e.g. `$INDEX`, `$index`
+- Exported variables are capitalized, e.g., `$PATH`
+- Script-scoped variables are lowercase, e.g., `$hostname`
 - Variables should be directly usable during copy-paste
 - Do **not** describe missing code parts (`#elided`, `#omitted`)
 - **Machine vs Host**: use "machine" for the NixOS system identity, "host" for the physical or virtual hardware
