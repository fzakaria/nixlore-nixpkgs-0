From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: add support for __structuredAttrs = true
Date: Fri, 05 Jun 2026 19:08:32 +0000
Message-ID: <528517.c4634651554@nixpkgs.nixlore.dev>
In-Reply-To: <528517@nixpkgs.nixlore.dev>
References: <528517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528517#issuecomment-4634651554
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be a duplicate of #526492

I hadn't seen that PR... And yes, the issue is the same.

Still, looking at it, I think this one is a better solution. It's simpler, and the fix is the same as the one used to fix other hooks with similar problems. I don't have tests for this, but a nixpkgs-review (currently running) should be enough, in my opinion.
