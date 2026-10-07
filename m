From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.buildRedist: test pkg-config, cmake modules
Date: Wed, 07 Oct 2026 12:54:31 +0000
Message-ID: <570754.c6038345857@nixpkgs.nixlore.dev>
In-Reply-To: <570754@nixpkgs.nixlore.dev>
References: <570754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570754#issuecomment-6038345857
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! I'll have to take a look at what these testers do. I'm specifically interested in case-sensitivity and completeness (i.e., every one we list is accounted for exactly and no additional ones are present, so we can detect addition or removal).

Since these are structured as derivations, I suppose including them in the checkPhase would amount to using whatever logic their derivation builder has (hopefully it's written as a script we can source and call) and manually invoking it. Doable but maybe messy.

Also didn't know about Nixpkgs-review's `--tests` flag, neat!
