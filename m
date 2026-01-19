From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Mon, 19 Jan 2026 20:55:09 +0000
Message-ID: <481734.c3770093416@nixpkgs.nixlore.dev>
In-Reply-To: <481734@nixpkgs.nixlore.dev>
References: <481734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481734#issuecomment-3770093416
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very strange: somehow pull_request_target is running the workflow files from either the head branch or master, not the base branch. Let me try re-running CI? If that doesn't work, I think it should be safe to bypass the queue/required status checks: the error is that the stuff on the target branch isn't yet present (because this PR hasn't been merged).
