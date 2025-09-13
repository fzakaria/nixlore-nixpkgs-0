From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: skip tests on incompatible kernel versions
Date: Sat, 13 Sep 2025 01:59:13 +0000
Message-ID: <442489.c3287369117@nixpkgs.nixlore.dev>
In-Reply-To: <442489@nixpkgs.nixlore.dev>
References: <442489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442489#issuecomment-3287369117
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a more targeted fix possible where we add `TestGetList`, `TestIgnoreLocallyBoundPorts`, and `TestPoller`

I guess via setting flags in `preCheck`?
