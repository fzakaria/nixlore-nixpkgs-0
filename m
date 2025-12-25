From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwtch: 0.1.7 -> 0.2.1
Date: Thu, 25 Dec 2025 21:46:03 +0000
Message-ID: <447618.c3691765742@nixpkgs.nixlore.dev>
In-Reply-To: <447618@nixpkgs.nixlore.dev>
References: <447618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447618#issuecomment-3691765742
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there was something odd going on vendoring go module dependencies. I found out about `proxyVendor`, let's see if that works any better...

It built twice with a `nix-collect-garbage` in between, so I think that's working.
