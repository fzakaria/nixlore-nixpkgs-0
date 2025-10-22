From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.18.2 -> 0.19.4
Date: Wed, 22 Oct 2025 03:05:01 +0000
Message-ID: <454144.c3430316710@nixpkgs.nixlore.dev>
In-Reply-To: <454144@nixpkgs.nixlore.dev>
References: <454144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454144#issuecomment-3430316710
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info.

It's sad to hear linux isn't getting as much support going forward, but I'm still grateful for the support it's had so far, and that the project builds _at all_ on linux.

> & macOS

Is the project at a point where it builds on mac now? We can add darwin to the enabled platforms here in nixpkgs if so.

> May be better to wait for next release.

Is that just a case of backporting https://github.com/Nexus-Mods/NexusMods.App/pull/4026? Assuming the files haven't diverged too much we can just fetch the relevant patches.
