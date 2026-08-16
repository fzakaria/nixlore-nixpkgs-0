From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Sun, 16 Aug 2026 10:36:16 +0000
Message-ID: <552662.c5306994338@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5306994338
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters Would there be a chance that we rewrite the hacky `mirrorFile` derivation in Bash and make it cleaner?
We can still check the output the output mirror files for potential changes.

Mirror files are meant for mirrors.
If downstream people happen to abuse the mirror file to inject arbitrary values/commands to `fetchurl`'s build script, that's their fault.
Such bug-level compatibility is probably beyond support.
