From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Mon, 08 Jun 2026 14:34:07 +0000
Message-ID: <528753.c4650074652@nixpkgs.nixlore.dev>
In-Reply-To: <528753@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#issuecomment-4650074652
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, after taking a closer look, I think it is necessary for you to rebase against `master` so that `nixpkgs-review` can pick up the `strictDeps` on `master`.

It seems `nixpkgs-review` uses `refs/pull/528753/merge` which was created by GitHub when you created or force-pushed a PR.
