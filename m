From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pull-request-target: increase retries for prepare step
Date: Sun, 02 Nov 2025 15:49:44 +0000
Message-ID: <457603.c3478061019@nixpkgs.nixlore.dev>
In-Reply-To: <457603@nixpkgs.nixlore.dev>
References: <457603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457603#issuecomment-3478061019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this works well, so far. I have not seen another one of these failures in the prepare step. I can see some of the workflow runs taking up to 50-ish seconds for that step, though - that certainly only happens when these requests are retried. It's still a few retries below the 10 times limit, so there's still room.

If anyone sees another one of these 422 errors in prepare, please let me know.
