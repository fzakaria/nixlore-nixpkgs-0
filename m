From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xray-tun: init at 0.0.8
Date: Sun, 11 Jan 2026 03:56:55 +0000
Message-ID: <475169.c3733968546@nixpkgs.nixlore.dev>
In-Reply-To: <475169@nixpkgs.nixlore.dev>
References: <475169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475169#issuecomment-3733968546
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish to remark that [based on statistics](https://github.com/goxray/tun/graphs/contributors), the upstream is not receiving much maintenance and while the PR author is trying to help, it still might not be enough for proxy softwares as they are security-related fast moving targets.

> I don't know what you're implying.

This is routine questions for adding a new package and it's used as a reference for other people.

> this is the only CLI TUN client for it.

Not really, there's at least the original `xray` that [supports TUN inbounds](https://github.com/XTLS/Xray-core/pull/5464).

> this would seem like a software for "a niche of 5 people" only to a person, not originating from these countries.

Then I'd suggest adding this package instead to:

1. the upstream https://github.com/goxray/tun directly
2. the [Nix User Repository](https://github.com/nix-community/nur) project

Both of these platforms allow users to get faster updates than Nixpkgs as one don't have to wait for channel tests.
