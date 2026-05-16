From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: avoid cpuinfo in build
Date: Sat, 16 May 2026 15:07:43 +0000
Message-ID: <520713.c4467218516@nixpkgs.nixlore.dev>
In-Reply-To: <520713@nixpkgs.nixlore.dev>
References: <520713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520713#issuecomment-4467218516
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would be nice to follow the `stdenv.hostPlatform` if possible

I agree with this statement at face value, but could you clarify what you mean exactly? The question is whether to merge this PR as-is to fix the Hydra failure (and possibly use `stdenv.hostPlatform` in a followup PR) or to wait for you or someone else to open an alternative instead of merging this PR.
