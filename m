From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] workflows/eval: disable swap
Date: Wed, 06 Aug 2025 17:10:53 +0000
Message-ID: <431491.c3160938112@nixpkgs.nixlore.dev>
In-Reply-To: <431491@nixpkgs.nixlore.dev>
References: <431491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431491#issuecomment-3160938112
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `Eval / compare (pull_request)` failure happens, because this tries to compare a different number of chunks between this branch and `release-25.05`. I have no idea why this didn't fail in the original PR, though.
