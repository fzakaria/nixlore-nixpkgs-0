From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.buildMix: compile non-deterministic deps in $out/src
Date: Fri, 17 Jul 2026 11:32:18 +0000
Message-ID: <506184.c5002803578@nixpkgs.nixlore.dev>
In-Reply-To: <506184@nixpkgs.nixlore.dev>
References: <506184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506184#issuecomment-5002803578
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned this PR into a draft and pushed some changes to address latest concern raised, but cannot test yet.
- [X] Register old `beamCopySourceHook` or new `beamCopySourceToSourceRootHook` depending on `erlangDeterministicBuilds`
- [X] Keep `./config` writable because some package write to it (eg. `surface_form_helpers`).
