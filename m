From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 8.2.2 -> 9.1.3, python3Packages.pysdl3: 0.9.8b9 -> 0.9.11b0
Date: Tue, 21 Apr 2026 15:37:33 +0000
Message-ID: <511947.c4289841137@nixpkgs.nixlore.dev>
In-Reply-To: <511947@nixpkgs.nixlore.dev>
References: <511947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511947#issuecomment-4289841137
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to add yourself as a maintainer you are more than welcome! I have been woefully busy with other things and have mostly moved away from tauon too, so haven't been able to allocate much time for nontrivial updates.
> 
> In the long term I'd likely drop maintainership of these packages, but there's a couple of things that I'd love to figure out before that, provided that I can find the time to do so:
> 
>     * Getting the doc hashes for PySDL3 to auto-update so r-ryantm actually becomes useful for that package, see [python3Packages.pysdl3: 0.9.8b9 -> 0.9.11b0 #468092 (comment)](https://github.com/NixOS/nixpkgs/pull/468092#discussion_r2596632651) (maybe adding unconditional `fetchurl` entries for each doc file and then choosing one of those instead of choosing the hashes at eval time?)
> 
>     * Getting OpenCC wired up. The library itself is packaged in nixpkgs already, but the python bindings are missing from pythonPackages and I have no idea how to approach that yet.
> 
> 
> There is also #490125 which I don't know how much work it would be. This should be as simple as pointing `buildRustPackage` at `src/lrclib-solver` but I haven't thought much about how it'd be best combined with building the main python package...

I can definitely take a look at the doc hash thing, your idea seems like it should work and is also what I would do.
The lrclib-solver stuff also seems pretty straightforward.

If I get a chance to hack on the package a bit soon I'll add myself as a maintainer then, thanks for letting me help out :)

Also, I missed the doc hashes during the update, I'll get to fixing that in a second.
