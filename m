From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ISSUE_TEMPLATE: fix unreproducible_package additional-context
Date: Wed, 27 May 2026 18:58:06 +0000
Message-ID: <524964.patch.3cb0a5b5b9b2@nixpkgs.nixlore.dev>
In-Reply-To: <524964@nixpkgs.nixlore.dev>
References: <524964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524964/commits/3cb0a5b5b9b2be3cb702a8360b477a12c50d9e2a
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/09_unreproducible_package.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
index 10d9d701cbac..14f5cc31993f 100644
--- a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
+++ b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
@@ -115,6 +115,7 @@ body:
       description: "Add any other context about the problem here."
     validations:
       required: false
+  - type: "textarea"
     id: "maintainers"
     attributes:
       label: "Notify maintainers"
