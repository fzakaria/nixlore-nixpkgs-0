From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sat, 01 Nov 2025 22:31:55 +0000
Message-ID: <457652.r3407807286@nixpkgs.nixlore.dev>
In-Reply-To: <457652@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#pullrequestreview-3407807286
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice!

(CI is complaining about treefmt)

treefmt diff
```diff
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 14b1d8301..899a05b38 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -45,8 +45,8 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
       'staging',
       'staging-next',
     ].includes(pull_request.base.ref),
-    'PR touches only packages in `pkgs/by-name/`.': files.every(({ filename }) =>
-      filename.startsWith('pkgs/by-name/'),
+    'PR touches only packages in `pkgs/by-name/`.': files.every(
+      ({ filename }) => filename.startsWith('pkgs/by-name/'),
     ),
```

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
