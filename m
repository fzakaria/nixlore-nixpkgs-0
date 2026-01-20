From: "c6rg0" <c6rg0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 1.4.9 -> 1.5.84
Date: Tue, 20 Jan 2026 12:29:04 +0000
Message-ID: <468269.c3772650185@nixpkgs.nixlore.dev>
In-Reply-To: <468269@nixpkgs.nixlore.dev>
References: <468269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468269#issuecomment-3772650185
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1.5.85 got released, https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/0a27618cd4f43017c8e2aa7b68172e64ba48eb23:
> 
> > This is the fifth and hopefully last 1.6 release candidate that
> > is API and ABI compatible with previous 1.4.x, 1.2.x and 1.0.x
> > releases.
> 
> Looks like it won't be too long anymore. We can probably update this PR to see if there's any surprises.

I was curious so I made sure that the new update doesn't change anything.
The new RC built by just changing the version number and hash. 
`nix-build -A pipewire.tests` ends up successful (besides that one broken test):
`SUMMARY: total=24; passed=23; skipped=0; failed=1; user=137.6s; system=14.6s; maxrss=4612`
`FAIL: pipewire-0.3/spa-benchmark-aec.test (Child process exited with code 255)`
