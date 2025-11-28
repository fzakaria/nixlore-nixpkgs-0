From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {go,go_latest}: Default to gccgo on platforms that normal Go doesn't support
Date: Fri, 28 Nov 2025 00:12:44 +0000
Message-ID: <461644.c3587553430@nixpkgs.nixlore.dev>
In-Reply-To: <461644@nixpkgs.nixlore.dev>
References: <461644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461644#issuecomment-3587553430
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consensus on Matrix seems to be that this is not desired:

> is gccgo relevant at all anymore? iirc they don't implement any of the new language features since generics were introduced
> they dont even support generics[…]
> looks like gccgo is stuck at go 1.18
> 1.18 without generics, even
> so definitely opposing this PR being merged

> +1 against because if we do that it'll only be a matter of time before Go package maintainers get yelled at because their shit doesn't build on ppc32 or whatever the fuck
> And it will be gccgo's fault

…and I don't care enough about Go to push this further. `libcap` builds fine with Go properly marked unavailable now, so I don't think this is blocking anything important from being built. :slightly_smiling_face:
