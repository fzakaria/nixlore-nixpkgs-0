From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_18: 18.9.1 -> 18.9.2
Date: Sat, 04 Jul 2026 10:45:47 +0000
Message-ID: <538338.r4629349272@nixpkgs.nixlore.dev>
In-Reply-To: <538338@nixpkgs.nixlore.dev>
References: <538338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538338#pullrequestreview-4629349272
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thank you for providing the version update! If you use teleport for yourself and want to help out providing the updates, think about [becoming a maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) for teleport.

I was working on the same update some days ago and was not happy with the upstream change regarding wasm-bindgen-cli.
It seems, they stated a version in their Makefile but now fetch this information from the `Cargo.lock` and just pull the latest version at the time of updating their lockfile. So it seems, we may have to update wasm-bindgen-cli more often.
I experimented with a way to keep the version, they originally stated in the Makefile, but did not come up with a solution.
Do you have more experience in this and did try something?

Otherwise, I think we just have to accept this and ride along with the update.

On another note, the new wasm-bindgen-cli version is already packaged in #525751, so we might just as well use that PR.
