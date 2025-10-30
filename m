From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: 0.12.0 -> 0.12.0-unstable-2025-10-13
Date: Thu, 30 Oct 2025 17:08:56 +0000
Message-ID: <456277.c3469090505@nixpkgs.nixlore.dev>
In-Reply-To: <456277@nixpkgs.nixlore.dev>
References: <456277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456277#issuecomment-3469090505
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Best not. This scion package is a networking protocol implementation, have you tested that all the users of it still work, such as `scion-bootstrapper` `scion-apps` `ioq3-scion`? If not, you are just breaking those for no reason, and updating to a version of the protocol that nothing supports, worth checking.

@MatthewCroughan makes a good point. We don't test any kind of heterogeneous compatibility across versions (although this would be quite useful). [`scionlabs`](https://www.scionlab.org/) used to be useful for this kind of thing but its been deprecated. I think waiting for a specific release is probably the best thing to ensure support.
