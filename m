From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 21 May 2026 18:08:29 +0000
Message-ID: <522703.c4511214276@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4511214276
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > didn't have any issues across Linux and mac
> 
> That's good. Any chance of changes across sqlite versions though? Or changes throughout time?

Not really something we can prepare for. Less problems than the last implementation. I suppose sqlite dump format is stable enough that we won't see any breakage in the future.
