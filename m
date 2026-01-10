From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.fish: default useBabelfish to true
Date: Sat, 10 Jan 2026 03:29:27 +0000
Message-ID: <477302.r3646408169@nixpkgs.nixlore.dev>
In-Reply-To: <477302@nixpkgs.nixlore.dev>
References: <477302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302#pullrequestreview-3646408169
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Yes, I think for us to move forward, one of the following options needs to be done:

1. Have assertions for `useBabelFish` across all shell hooks in NixOS. (probably the worst option)
2. Fix the `babelfish` call in the module. (preferable)
3. Disable it by default and add a small notice in the option description.
