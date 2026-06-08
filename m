From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama 0.30.5 (Darwin)
Date: Mon, 08 Jun 2026 19:41:31 +0000
Message-ID: <529280.c4652780840@nixpkgs.nixlore.dev>
In-Reply-To: <529280@nixpkgs.nixlore.dev>
References: <529280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529280#issuecomment-4652780840
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak That was quick, thank you!

As for the CI process: Obtaining information via the [Hydra Web UI](https://hydra.nixos.org/) was impaired yet again. Searching for the simple substring "ollama" only resulted in HTTP code 500 due to database access timeouts, for several attempts spread over 15-ish minutes, until I got lucky. I take this as an indicator of Hydra being under high stresses. Package maintainers and end users alike suffer the fallout.  No PM is at fault, and I appreciate your work!

Also, it is called the unstable branch for a reason, after all, and hence I expect breakages to happen. I typically revert the offending package.nix to an earlier commit in a personal branch of mine and move on to checking/creating a GitHub issue as necessary. No sweat. Hydra however is obviously sweating a lot. 😬
