From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.livebook-service: increase service readiness timeout
Date: Thu, 10 Dec 2026 08:03:10 +0000
Message-ID: <599917.c7579412797@nixpkgs.nixlore.dev>
In-Reply-To: <599917@nixpkgs.nixlore.dev>
References: <599917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599917#issuecomment-7579412797
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210080310.gxWiV2sibyIm7jgU4w0Z5A-3PrujZAaZ1DGZ84ooBgs@z>

```
vm-test-run-livebook-service> [233.00s] machine: (finished: waiting for TCP port 20123 on localhost, in 62.03 seconds)
```

On github actions for aarch64-linux.

So I propose to keep 80 seconds, @adamcstephens if that's alright. This allows people to use https://github.com/Defelo/nixpkgs-review-gha for helping review livebook updates.

Or if this is unnecessary just to make github actions runners behave, feel free to let me know, I can close this.
