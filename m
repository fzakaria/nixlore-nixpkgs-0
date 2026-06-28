From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keras: 3.14.1 -> 3.15.0
Date: Sun, 28 Jun 2026 11:54:52 +0000
Message-ID: <535171.c4826008695@nixpkgs.nixlore.dev>
In-Reply-To: <535171@nixpkgs.nixlore.dev>
References: <535171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535171#issuecomment-4826008695
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > New dep on litert-torch for the LiteRT torch converter.
> 
> It's unpackaged and depends on `ai-edge-litert` which is currently broken. I'd prefer to not included if it can be omitted.
> 
> > @GaetanLepage I genuinely don't feel like it's worth requiring an ACK for changes like this one? CI-that-we-can-afford being green and all
> 
> I agree, but this is the common rule enforced for all committers and PRs. Also, sometimes I can make mistakes, even on these "trivial" bumps. Hence it's always good to have a second pair of eyes going through the PR. Having said that, I think that it would make sense for me to solo-merge PRs I'm sure are valid.

maybe we could loosen requirements for PR's from maintains and on leaf packages
