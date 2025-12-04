From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.regex: 2025.9.18 -> 2025.11.3
Date: Thu, 04 Dec 2025 08:15:01 +0000
Message-ID: <467470.c3610807130@nixpkgs.nixlore.dev>
In-Reply-To: <467470@nixpkgs.nixlore.dev>
References: <467470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467470#issuecomment-3610807130
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for making the change. When would I want to target which upstream branch? On my previous pr I tried targeting unstable just for the nixpkgs-ci bot to instructed me to target master instead.

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions

unstable is just for the CI to mark where on the master branch it has built 

> And it's indeed rebuilding a lot of packages, tired running `nixpkgs-review` but that killed my build machine 😅

Same, haha. There are some flags you can set to limit the parallelism of the nix daemon https://nix.dev/manual/nix/2.24/advanced-topics/cores-vs-jobs
