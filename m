From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Sat, 30 Aug 2025 14:00:34 +0000
Message-ID: <438368.c3239284647@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3239284647
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > give maintainers chance to veto
> 
> I oppose letting anyone veto against `knownVulnerabilities`

Yes, I was talking more generally when I said that.[^1] While most of my comment applies to `knownVulnerabilities`, some of it is only relevant when dropping or breaking packages for other reasons.

[^1]: Although, it's still possible that a PR may be opened that _incorrectly_ marks something as vulnerable. In that scenario, the additional eyeballs help to identify that it is in fact **not** vulnerable.
