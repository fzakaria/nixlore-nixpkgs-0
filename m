From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zammad: 7.1.3 -> 7.2.2
Date: Mon, 05 Oct 2026 13:51:01 +0000
Message-ID: <568263.c5995841473@nixpkgs.nixlore.dev>
In-Reply-To: <568263@nixpkgs.nixlore.dev>
References: <568263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568263#issuecomment-5995841473
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gitlab-* timed out locally, I hope it is still working, but I cannot really test it

About to timeout for me locally as well I guess. gitlab-* still build fine on master and this branch still merges cleanly: Should still work.

> but since zammad has actively exploited CVEs I want to go ahead and merge this anyhow.

I'd like to too, sadly zammad deprecating elasticsearch 7 support blocks this, as noted by @NetaliDev.

https://github.com/zammad/zammad/blob/develop/BREAKING_CHANGES.md#elasticsearch-7-is-no-longer-supported-815-is-the-new-minimum
