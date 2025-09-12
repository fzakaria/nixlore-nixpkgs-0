From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ISSUE_TEMPLATE/03_bug_report_nixos: remove git blame
Date: Fri, 12 Sep 2025 17:50:10 +0000
Message-ID: <442428.patch.631be7a18e19@nixpkgs.nixlore.dev>
In-Reply-To: <442428@nixpkgs.nixlore.dev>
References: <442428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442428/commits/631be7a18e1942090e236425acfcbb066b577ae3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is annyoing advice. I am getting pinged for stuff that I have zero
interest in, just because I do treewides.
---
 .github/ISSUE_TEMPLATE/03_bug_report_nixos.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
index de8ac36e467f..4e783e424728 100644
--- a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
+++ b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
@@ -103,7 +103,7 @@ body:
 
         Please note that the maintainer attribute name does not always match the maintainer's GitHub username. If that occurs, try looking in [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) for the maintainer attribute name, and checking if the maintainer has a listed GitHub username.
 
-        If in doubt, check `git blame` for whoever last touched the module, or check the associated package's maintainers. Please add the mentions above the `---` characters.
+        If in doubt, check the associated package's maintainers. Please add the mentions above the `---` characters.
       value: |2
 
 
