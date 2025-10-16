From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: october 2025 releases
Date: Thu, 16 Oct 2025 18:54:21 +0000
Message-ID: <452225.c3412421452@nixpkgs.nixlore.dev>
In-Reply-To: <452225@nixpkgs.nixlore.dev>
References: <452225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452225#issuecomment-3412421452
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-452225-to-release-25.05 origin/release-25.05
cd .worktree/backport-452225-to-release-25.05
git switch --create backport-452225-to-release-25.05
git cherry-pick -x 4726dc86b6cd5e32fd19827b0dd3be4c1f78fa9c fd483c94c3371caee0cbfa1380b301141a0a379b 90d86c1f9d3aa11ca4c8af0afaec457c77ce7fc9 46598b027c5902605427d6857e8837bdc232a358 ac5fa53e1dda7bf9b3052a4a90e54a33a0d38f52 722fa190e620cadbd3a3c46b67f8904eeee83c7e 4d731f56cd1715c15446d3f5da7b3837ae4445d0 6daf1322262da72c073213cca70aae9e2a8ecdf1 9383176765fbae5ce67cc902e19c6cba255a5a1e
```
