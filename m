From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ISSUE_TEMPLATE: fix documentation proposal field
Date: Tue, 09 Jun 2026 13:14:35 +0000
Message-ID: <529933.patch.0b2ab0a3c8c2@nixpkgs.nixlore.dev>
In-Reply-To: <529933@nixpkgs.nixlore.dev>
References: <529933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529933/commits/0b2ab0a3c8c2bd6e46e03a96b489bb43fcd729f5
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/08_documentation_request.yml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/.github/ISSUE_TEMPLATE/08_documentation_request.yml b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
index 608a4ba4da84..2850de080862 100644
--- a/.github/ISSUE_TEMPLATE/08_documentation_request.yml
+++ b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
@@ -39,7 +39,6 @@ body:
       description: |
         If possible, please draft a tentative documentation chapter to resolve this issue.
         Your proposal should be written in CommonMark Markdown, optionally enhanced with [Nix-specific extensions](https://github.com/NixOS/nixpkgs/tree/master/doc#syntax).
-      render: "markdown"
     validations:
       required: false
   - type: "textarea"
