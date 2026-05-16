From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve.mkDerivation: set `strictDeps` & `__structuredAttrs` to true
Date: Sat, 16 May 2026 23:36:52 +0000
Message-ID: <521001.c4468538209@nixpkgs.nixlore.dev>
In-Reply-To: <521001@nixpkgs.nixlore.dev>
References: <521001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521001#issuecomment-4468538209
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This raises a question about whether callers should set these, or builders should force the issue.
> 
> I'm not sure who's the keeper of knowledge about nixpkgs' preference on this, but I guess forcibly setting them in the builder here is technically a breaking change. (Fix commit here demonstrates, and there are consumers outside of nixpkgs we can't just fix.)
> 
> Not passing judgement either way for now; just noting since it has implications for timeline and whether we need a changelog entry.

@siraben Curious if you have perspective on this since I see your strictDeps fix PR. :)
