From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: fix fetchedMavenDeps hash
Date: Mon, 05 Jan 2026 13:42:10 +0000
Message-ID: <475604.c3710474737@nixpkgs.nixlore.dev>
In-Reply-To: <475604@nixpkgs.nixlore.dev>
References: <475604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475604#issuecomment-3710474737
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sure seems that way... 

Maybe there's something wrong with the vendoring that's making it nondeterministic? What hash did you get?  If it matches with `sha256-Sa2OpgJoOvKtIZCjAOAJNVqSqbCcF13yVcXZvtk1s3M=` then it's at least reproducible for the time being. This is really strange
