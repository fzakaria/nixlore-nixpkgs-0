From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: call first line of commit message "subject" instead of "summary"
Date: Tue, 17 Nov 2026 00:46:29 +0000
Message-ID: <589262.patch.be9ad5588f3a@nixpkgs.nixlore.dev>
In-Reply-To: <589262@nixpkgs.nixlore.dev>
References: <589262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589262/commits/be9ad5588f3a517cf1db1293808677ca9fd726fd
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4441636156
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 587ae1a55334..202927e8cf6c 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -976,7 +976,7 @@ The following situations are fully or partially exempt:
 
 * Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
 
-* Any form of automation (including LLMs) may be used to generate the summary (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
+* Any form of automation (including LLMs) may be used to generate the subject (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
   Disclosure of this is not required.
   Whether automation is used or not, adhering to our [commit conventions](#commit-conventions) remains required.
 
