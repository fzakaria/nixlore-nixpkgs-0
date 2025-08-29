From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ISSUE_TEMPLATE: revert one-sentence-per-line for package_request
Date: Fri, 29 Aug 2025 19:31:20 +0000
Message-ID: <438359.patch.792b94e7535b@nixpkgs.nixlore.dev>
In-Reply-To: <438359@nixpkgs.nixlore.dev>
References: <438359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438359/commits/792b94e7535b403a3ae83cffd18486e804ab1a2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We tried, but GitHub's markdown renderer will render these newlines
there, so going back to "real" paragraphs.

Also fixed the emphasis slightly, since "via Issues" is not bold, "via a
Pull Request" is also made not bold for consistency. Puts the focus more
on the "contribute" link as well.

(cherry picked from commit 57cf2183572a58d55048d63bea00a0a0c46ea1ea)
---
 .github/ISSUE_TEMPLATE/10_package_request.yml | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
index 3f5fb06691b6..e7bff36f7d3c 100644
--- a/.github/ISSUE_TEMPLATE/10_package_request.yml
+++ b/.github/ISSUE_TEMPLATE/10_package_request.yml
@@ -16,14 +16,9 @@ body:
           </a>
         </p>
 
-        Thank you for your interest in packaging new software in Nixpkgs.
-        Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer accepting package requests** via Issues.
+        Thank you for your interest in packaging new software in Nixpkgs. Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer accepting package requests** via Issues.
 
-        As a [volunteer community][community], we are always open to new contributors.
-        If you wish to see this package in Nixpkgs, **we encourage you to [contribute] it yourself, via a Pull Request**.
-        Anyone can [become a package maintainer][maintainers]!
-        You can find language-specific packaging information in the [Nixpkgs Manual][nixpkgs].
-        Should you need any help, please reach out to the community on [Matrix] or [Discourse].
+        As a [volunteer community][community], we are always open to new contributors. If you wish to see this package in Nixpkgs, **we encourage you to [contribute] it yourself**, via a Pull Request. Anyone can [become a package maintainer][maintainers]! You can find language-specific packaging information in the [Nixpkgs Manual][nixpkgs]. Should you need any help, please reach out to the community on [Matrix] or [Discourse].
 
         [community]: https://nixos.org/community
         [contribute]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
