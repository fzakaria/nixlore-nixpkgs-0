From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CONTRIBUTING: sync the PR template section with the template
Date: Mon, 09 Nov 2026 16:27:44 +0000
Message-ID: <585559.patch.1e231dbd1b27@nixpkgs.nixlore.dev>
In-Reply-To: <585559@nixpkgs.nixlore.dev>
References: <585559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585559/commits/1e231dbd1b272ee2fd7d3b32c0295de8914ffa65
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Pull request template` section described checkboxes that are no
longer there. The release note entries were never described, while the
contribution standards paragraph claimed they were the "last two
checkboxes". They are now the first two, since, well… the template was
reordered.

Apparently, some readers take this section as authoritative description
of what the template asks for. So fixing stale references seemed
important for these readers.
---
 CONTRIBUTING.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index bee2e5675ea8..d63ad02da3ed 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -204,9 +204,14 @@ It's important to test a modified package's executables.
 Look into `./result/bin` and run all files in there, or at a minimum, the main executable.
 For example, if you make a change to `texlive`, you probably would only check the binaries associated with the change you made, rather than testing all of them.
 
+#### Release notes
+
+The last two entries are about [release notes](#release-notes).
+Only check the first one when a package update is major or breaking, and the second one when a NixOS module is added or receives a significant update.
+
 #### Meets Nixpkgs contribution standards
 
-The last two checkboxes are about whether it fits the guidelines in this `CONTRIBUTING.md` file.
+The first two checkboxes are about whether the change fits the guidelines in this `CONTRIBUTING.md` file together with the READMEs of the areas it touches, and whether it follows the [automation/AI policy](#automationai-policy).
 This document details our standards for commit messages, reviews, licensing of contributions, etc...
 Everyone should read and understand these standards before submitting a pull request.
 
