From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nim-unwrapped-2_2: Remove the invalid `gimportc` from patch
Date: Thu, 19 Mar 2026 11:07:15 +0000
Message-ID: <501273.c4089367102@nixpkgs.nixlore.dev>
In-Reply-To: <501273@nixpkgs.nixlore.dev>
References: <501273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501273#issuecomment-4089367102
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be best to do it in this pr: #496960 as it's a huge refactor to the versions.
> 
> I see the openssl patch file is unchanged in that PR. Would it be alright to just keep this PR so this change can go out without needing to wait for the refactor?

I think it's best if we do it all at once. The refactor is mostly done, it's just the QOL (non-blocking) changes, like bootstrapping the compiler.
