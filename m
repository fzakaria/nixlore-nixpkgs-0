From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: Bump cachix/cachix-action
Date: Sat, 28 Nov 2026 02:18:47 +0000
Message-ID: <594431.patch.2c73db87df0c@nixpkgs.nixlore.dev>
In-Reply-To: <594431@nixpkgs.nixlore.dev>
References: <594431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594431/commits/2c73db87df0cb025d83bbf54448cf0532a2eea6d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from 0203c83b2290520cb3784590a1283885371d5907 to ae1cbf444b9889291590b7d87f4b676406df16aa.
- [Release notes](https://github.com/cachix/cachix-action/releases)
- [Changelog](https://github.com/cachix/cachix-action/blob/master/RELEASE.md)
- [Commits](https://github.com/cachix/cachix-action/compare/0203c83b2290520cb3784590a1283885371d5907...ae1cbf444b9889291590b7d87f4b676406df16aa)

---
updated-dependencies:
- dependency-name: cachix/cachix-action
  dependency-version: ae1cbf444b9889291590b7d87f4b676406df16aa
  dependency-type: direct:production
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit be65280cde710f6daf561807325d51cb1ec84d3a)
---
 .github/workflows/build.yml | 2 +-
 .github/workflows/check.yml | 2 +-
 .github/workflows/eval.yml  | 2 +-
 .github/workflows/lint.yml  | 4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 939512240931..5245efd5406b 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -60,7 +60,7 @@ jobs:
           # Sandbox is disabled on MacOS by default.
           extra_nix_config: sandbox = true
 
-      - uses: cachix/cachix-action@0203c83b2290520cb3784590a1283885371d5907 # v17
+      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index ac96147b8d7b..fc1ac703970d 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -226,7 +226,7 @@ jobs:
 
       - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@0203c83b2290520cb3784590a1283885371d5907 # v17
+      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 49f29617490c..9987e0bc4b4f 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -188,7 +188,7 @@ jobs:
       - name: Install Nix
         uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@0203c83b2290520cb3784590a1283885371d5907 # v17
+      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index 50168b17f3e5..8f49a87d6e0a 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -64,7 +64,7 @@ jobs:
 
       - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@0203c83b2290520cb3784590a1283885371d5907 # v17
+      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
@@ -90,7 +90,7 @@ jobs:
 
       - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@0203c83b2290520cb3784590a1283885371d5907 # v17
+      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
