From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 8.16.2 -> 9.4.0; python3.13 -> python3.14; fix build
Date: Tue, 03 Mar 2026 21:07:26 +0000
Message-ID: <494483.c3993543634@nixpkgs.nixlore.dev>
In-Reply-To: <494483@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483#issuecomment-3993543634
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Decisions:
> 
> 1. Is updating to python3.14 ok here?
> 2. Is [working around](https://github.com/NixOS/nixpkgs/pull/494483/commits/0431d32b1175dae6f471d9cea3c9fc664d9fe25d) https://github.com/NixOS/nixpkgs/issues/493843 until https://github.com/NixOS/nixpkgs/pull/493988 passes through staging ok?
> 3. Should this be backported to 25.11? It contains security fixes, but it's also a major version bump and it depends on python 3.14.

My two cents:
1. I'm not sure about. I reckon it should be fine, everything builds right now and it gets  a new version out, though I'm not aware of procedure around python versions either
2. I don't see a problem, as long as the change won't break the build when it does hit master and cause an immediate build failure that needs to be resolved, letting us just remove the fix when we next update.
3. I don't think it is appropriate, a major version bump, along with noted new features isn't stable, the interface is changing, and it isn't just patches and bug fixes. This is why I didn't backport the 8.16 update to staging, new ai features.
