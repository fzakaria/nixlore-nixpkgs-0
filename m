From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: enable structuredAttrs
Date: Wed, 04 Nov 2026 13:03:15 +0000
Message-ID: <583150.c6631336149@nixpkgs.nixlore.dev>
In-Reply-To: <583150@nixpkgs.nixlore.dev>
References: <583150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583150#issuecomment-6631336149
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey there, thanks for the PR. Is it linked to your issue #583149?

This PR is necessary because of that issue as prep for https://github.com/NixOS/nixpkgs/pull/580477, but it does not fix it.

> Seems the issue is caused by the manual generation (from your diff) so I am surprised the nix build can fix this.

It can't (at least not like this). I open PRs (and issues where warranted) for every go module that doesn't produce identical output when enabling structuredAttrs (details omitted) to make the above PR easy to validate.

> Could you maybe rebase to trigger a new CI try? There were GH issues a few hours ago.

Closed and re-opened again
