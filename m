From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updatecli: enable structuredAttrs
Date: Sun, 06 Dec 2026 19:31:01 +0000
Message-ID: <598140.c7463464421@nixpkgs.nixlore.dev>
In-Reply-To: <598140@nixpkgs.nixlore.dev>
References: <598140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598140#issuecomment-7463464421
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't fix the issue, but the issue is the reference for the difference and the reason for the PR. https://github.com/NixOS/nixpkgs/pull/580477 will enable structuredAttrs by default for go packages and I open separate PRs for the packages that don't produce identical output.

If it fixed the issue I would have added a "Fixes: <issue>" trailer
