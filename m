From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.sglang: init at 0.5.12.post1
Date: Sun, 31 May 2026 18:42:13 +0000
Message-ID: <525141.r4397393784@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141#pullrequestreview-4397393784
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a quick look, this PR looks promising. A few points though:
- I get that it was easier to iterate in a single PR, but it would be easier to split it up (if possible)
- For all packages where you don't run the tests, it's preferable to explicitly set `doCheck = false`, along with a comment explaining why ("no tests", "tests require a GPU", etc.)
- I'm already working on FA4 in https://github.com/NixOS/nixpkgs/pull/525633, so let's handle this one separately
- I know that `quack-kernels` was identified as a `vllm` dependency in @CertainLach 's PR https://github.com/NixOS/nixpkgs/pull/498040. I'm not sure if there's already a draft for it somewhere.

Well done for all this work!
