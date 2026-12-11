From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: Bump cachix/cachix-action
Date: Fri, 11 Dec 2026 11:23:30 +0000
Message-ID: <600736.patch.0958a72c2420@nixpkgs.nixlore.dev>
In-Reply-To: <600736@nixpkgs.nixlore.dev>
References: <600736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600736/commits/0958a72c24200329bf791bed6c9c0ef41d17ee97
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from ae1cbf444b9889291590b7d87f4b676406df16aa to db925c3132f7fabf33e4c53b1da69595cfb2405a.
- [Release notes](https://github.com/cachix/cachix-action/releases)
- [Changelog](https://github.com/cachix/cachix-action/blob/master/RELEASE.md)
- [Commits](https://github.com/cachix/cachix-action/compare/ae1cbf444b9889291590b7d87f4b676406df16aa...db925c3132f7fabf33e4c53b1da69595cfb2405a)

---
updated-dependencies:
- dependency-name: cachix/cachix-action
  dependency-version: db925c3132f7fabf33e4c53b1da69595cfb2405a
  dependency-type: direct:production
...

Signed-off-by: dependabot[bot] <support@github.com>
---
 .github/workflows/build.yml | 2 +-
 .github/workflows/check.yml | 2 +-
 .github/workflows/eval.yml  | 2 +-
 .github/workflows/lint.yml  | 6 +++---
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 5245efd5406b..2385fd7724fc 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -60,7 +60,7 @@ jobs:
           # Sandbox is disabled on MacOS by default.
           extra_nix_config: sandbox = true
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 9bbf1e12fd41..5e3780ca2ab6 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -226,7 +226,7 @@ jobs:
 
       - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index fd1765e208fd..e234c06ebd6f 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -188,7 +188,7 @@ jobs:
       - name: Install Nix
         uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index 6b9f0667397b..0a8a2f3a7e0c 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -64,7 +64,7 @@ jobs:
 
       - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
@@ -90,7 +90,7 @@ jobs:
 
       - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
@@ -120,7 +120,7 @@ jobs:
 
       - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
 
-      - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
+      - uses: cachix/cachix-action@db925c3132f7fabf33e4c53b1da69595cfb2405a # v17
         continue-on-error: true
         with:
           # The nixpkgs-gha cache should not be trusted or used outside of Nixpkgs and its forks' CI.
