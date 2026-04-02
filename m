From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli_0_2_117: init at 0.2.117
Date: Thu, 02 Apr 2026 11:03:57 +0000
Message-ID: <505968.r4049940335@nixpkgs.nixlore.dev>
In-Reply-To: <505968@nixpkgs.nixlore.dev>
References: <505968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505968#pullrequestreview-4049940335
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hii @MrProgrammerMan, Please make sure to follows our [commit convention](https://github.com/NixOS/nixpkgs/tree/master/pkgs#commit-conventions).

In this case you actually create new package, so it should be: 
`wasm-bindgen-cli_0_2_117: init at 0.2.117`

Also please change the [top-level alias](https://github.com/NixOS/nixpkgs/blob/8d8c1fa5b412c223ffa47410867813290cdedfef/pkgs/top-level/aliases.nix#L2065) to point to this new version too.
