From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ISSUE_TEMPLATE: sync maintainers
Date: Wed, 27 May 2026 18:58:07 +0000
Message-ID: <524964.patch.9851fa8db0d3@nixpkgs.nixlore.dev>
In-Reply-To: <524964@nixpkgs.nixlore.dev>
References: <524964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524964/commits/9851fa8db0d32849138fa48e3c254b4651c08690
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/ISSUE_TEMPLATE/01_bug_report.yml             | 6 +++++-
 .github/ISSUE_TEMPLATE/02_bug_report_darwin.yml      | 8 ++++++--
 .github/ISSUE_TEMPLATE/03_bug_report_nixos.yml       | 7 ++++---
 .github/ISSUE_TEMPLATE/04_build_failure.yml          | 6 +++++-
 .github/ISSUE_TEMPLATE/05_update_request.yml         | 6 +++++-
 .github/ISSUE_TEMPLATE/06_module_request.yml         | 6 +++++-
 .github/ISSUE_TEMPLATE/07_backport_request.yml       | 6 +++++-
 .github/ISSUE_TEMPLATE/08_documentation_request.yml  | 6 +++++-
 .github/ISSUE_TEMPLATE/09_unreproducible_package.yml | 6 +++++-
 9 files changed, 45 insertions(+), 12 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index e0d045fcef1a..32b113cf609b 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -100,7 +100,11 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
+
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
index ec154aad73a4..6bce11a3762e 100644
--- a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
+++ b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
@@ -112,9 +112,13 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
 
-        If this issue is related to the Darwin packaging architecture as a whole, or is related to the core Darwin frameworks, consider mentioning the `@NixOS/darwin-core` team.
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
+
+        If this issue is related to the Darwin packaging architecture as a whole, or is related to the core Darwin frameworks, consider including the `@NixOS/darwin-core` team
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
index 762bf654fcd1..739758f5b618 100644
--- a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
+++ b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
@@ -100,11 +100,12 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the `meta.maintainers` list of the offending module. This is done by prefixing the person's username with an '@' character. You can quickly go to the source code of a module by searching for it on the [NixOS Option Search](https://search.nixos.org/options) and clicking the "Declared in..." button.
+        Please mention the related maintainers / teams
 
-        Please note that the maintainer attribute name does not always match the maintainer's GitHub username. If that occurs, try looking in [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) for the maintainer attribute name, and checking if the maintainer has a listed GitHub username.
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/);
+        If there are none, check the maintainers / teams of the related package
 
-        If in doubt, check the associated package's maintainers. Please add the mentions above the `---` characters.
+        Write above the `---` characters in the template below
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
index 8acd23b11406..6d359fa5ea78 100644
--- a/.github/ISSUE_TEMPLATE/04_build_failure.yml
+++ b/.github/ISSUE_TEMPLATE/04_build_failure.yml
@@ -110,7 +110,11 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
+
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/05_update_request.yml b/.github/ISSUE_TEMPLATE/05_update_request.yml
index 684527fd5fa2..258e7766744f 100644
--- a/.github/ISSUE_TEMPLATE/05_update_request.yml
+++ b/.github/ISSUE_TEMPLATE/05_update_request.yml
@@ -85,7 +85,11 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
+
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/06_module_request.yml b/.github/ISSUE_TEMPLATE/06_module_request.yml
index 2c107196843a..149db0ee1d27 100644
--- a/.github/ISSUE_TEMPLATE/06_module_request.yml
+++ b/.github/ISSUE_TEMPLATE/06_module_request.yml
@@ -60,7 +60,11 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
+
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/07_backport_request.yml b/.github/ISSUE_TEMPLATE/07_backport_request.yml
index 7d2644fdfa76..d7f275a6bc97 100644
--- a/.github/ISSUE_TEMPLATE/07_backport_request.yml
+++ b/.github/ISSUE_TEMPLATE/07_backport_request.yml
@@ -65,7 +65,11 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
+
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/08_documentation_request.yml b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
index eb25fb29094f..bdf857ba9438 100644
--- a/.github/ISSUE_TEMPLATE/08_documentation_request.yml
+++ b/.github/ISSUE_TEMPLATE/08_documentation_request.yml
@@ -47,7 +47,11 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
+
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
       value: |2
 
 
diff --git a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
index 14f5cc31993f..78c14cc13481 100644
--- a/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
+++ b/.github/ISSUE_TEMPLATE/09_unreproducible_package.yml
@@ -120,7 +120,11 @@ body:
     attributes:
       label: "Notify maintainers"
       description: |
-        Please mention the people who are in the **Maintainers** list of the offending package. This is done by searching for the package on the [NixOS Package Search](https://search.nixos.org/packages) and mentioning the people listed under **Maintainers** by prefixing their GitHub usernames with an '@' character. Please add the mentions above the `---` characters in the template below.
+        Please mention the related maintainers / teams
+
+        They are most easily fetched by copying them from [NixOS Search](https://search.nixos.org/)
+
+        Write above the `---` characters in the template below
       value: |2
 
 
