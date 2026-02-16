From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] workflows/{bot,check,teams}: pin bottleneck version
Date: Mon, 16 Feb 2026 00:07:16 +0000
Message-ID: <490870.patch.bef95a7c0aec@nixpkgs.nixlore.dev>
In-Reply-To: <490870@nixpkgs.nixlore.dev>
References: <490870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490870/commits/bef95a7c0aeccd589e81742e5d6691b437e6be13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c249afb8516eb3be1fbecb558289ba75b589760c)
---
 .github/workflows/bot.yml   | 2 +-
 .github/workflows/check.yml | 2 +-
 .github/workflows/teams.yml | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
index a95470292a4f..9de4fb194350 100644
--- a/.github/workflows/bot.yml
+++ b/.github/workflows/bot.yml
@@ -53,7 +53,7 @@ jobs:
             ci/github-script
 
       - name: Install dependencies
-        run: npm install @actions/artifact@5.0.3 bottleneck
+        run: npm install @actions/artifact@5.0.3 bottleneck@2.19.5
 
       # Use a GitHub App, because it has much higher rate limits: 12,500 instead of 5,000 req / hour.
       - uses: actions/create-github-app-token@29824e69f54612133e76f7eaac726eef6c875baf # v2.2.1
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 3b9de597f64d..8ce770139c9b 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -43,7 +43,7 @@ jobs:
             ci/github-script
 
       - name: Install dependencies
-        run: npm install bottleneck
+        run: npm install bottleneck@2.19.5
 
       - name: Log current API rate limits
         env:
diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
index 625195834fb4..9533b90f2bdd 100644
--- a/.github/workflows/teams.yml
+++ b/.github/workflows/teams.yml
@@ -38,7 +38,7 @@ jobs:
             maintainers/github-teams.json
 
       - name: Install dependencies
-        run: npm install bottleneck
+        run: npm install bottleneck@2.19.5
 
       - name: Synchronise teams
         uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
