From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spamassassin: enable strictDeps, enable structuredAttrs
Date: Fri, 23 Oct 2026 23:37:18 +0000
Message-ID: <577552.c6376895592@nixpkgs.nixlore.dev>
In-Reply-To: <577552@nixpkgs.nixlore.dev>
References: <577552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577552#issuecomment-6376895592
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin`
> ❌ 1 package failed to build:
> 
> 
> spamassassin

Could you please take a look earlier in the log and see if maybe something is missing that broke because of `strictDeps`? And/or check if it's the `strictDeps` or `structuredAttrs` that broke this on darwin?
