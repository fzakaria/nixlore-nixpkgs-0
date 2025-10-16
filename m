From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.19 -> 2025.19.1
Date: Thu, 16 Oct 2025 22:45:29 +0000
Message-ID: <452752.r3347234593@nixpkgs.nixlore.dev>
In-Reply-To: <452752@nixpkgs.nixlore.dev>
References: <452752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452752#pullrequestreview-3347234593
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on `aarch64-darwin` with the same example as https://github.com/NixOS/nixpkgs/pull/450298#pullrequestreview-3319288757 :)

By the way @niklaskorz, I'm still fairly new to being a package maintainer in Nixpkgs but I wanted to ask, how do tests generally work? E.g. would it make sense to commit that "Hello, world!" example as an actual test that'd get run in CI, in which case the process for approving a bot-generated PR for this would just be to read the changelog and then see if CI passes? Do you think that provide any more value than the version check we already have?

Reviewed-by: samestep <samestep@users.noreply.github.com>
