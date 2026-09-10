From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: patch `got` dependency
Date: Thu, 10 Sep 2026 15:38:37 +0000
Message-ID: <561938.c5621325479@nixpkgs.nixlore.dev>
In-Reply-To: <561938@nixpkgs.nixlore.dev>
References: <561938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561938#issuecomment-5621325479
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch was copied from [yarnpkg/berry#7249](https://github.com/yarnpkg/berry/pull/7249) and upstream has neither merged nor reviewed it yet.

I did not copy that patch. I was inspired by https://github.com/sindresorhus/got/commit/1e49781eff61a568af68a0f328bb245b2effe9cb which was released in got v14.6.0

I also tested by building `akkoma-admin-fe` locally which is failing for me with the same error without the patch.

I was also able to confirm this fix on GitHub Actions:
- fail on `staging-next`: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/34495889694
- success on this PR: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/34495651482
