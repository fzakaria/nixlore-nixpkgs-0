From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubefwd: 1.22.5 -> 1.25.9
Date: Wed, 04 Feb 2026 08:49:59 +0000
Message-ID: <476762.c3846136024@nixpkgs.nixlore.dev>
In-Reply-To: <476762@nixpkgs.nixlore.dev>
References: <476762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476762#issuecomment-3846136024
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cjimti I think @SuperSandro2000  meant that you should remove the 3rd commit (the last one at that time) you added to re-trigger the CI. They proposed 2 alternative approaches to trigger the CI in the future:
- closing & reopening the PR
- amending the last commit (2nd one in this case) without making any code changes. this will result in a new commit ID and then you can force push this to trigger the CI without introducing dummy commits (to keep the history clean)

So I think ideally this PR should have 2 commits:
1. kubefwd: 1.22.5 -> 1.25.9 (your last (4th) commit should be merged into this as a fixup)
2. kubefwd: add cjimti as maintainer
