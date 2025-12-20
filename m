From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/labeler: do not auto-tag backports for backport
Date: Sat, 20 Dec 2025 01:14:01 +0000
Message-ID: <472196.c3677155436@nixpkgs.nixlore.dev>
In-Reply-To: <472196@nixpkgs.nixlore.dev>
References: <472196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472196#issuecomment-3677155436
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the labeller actually refer to the base branch's .github/labeler-no-sync.yml file or does it always use master?

Per the docs, it uses the base branch (pull_request_target).
