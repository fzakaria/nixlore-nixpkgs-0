From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.22.1 -> 2025.23.2
Date: Sun, 30 Nov 2025 16:24:01 +0000
Message-ID: <463896.r3521670986@nixpkgs.nixlore.dev>
In-Reply-To: <463896@nixpkgs.nixlore.dev>
References: <463896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463896#pullrequestreview-3521670986
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`shader-slang.passthru.tests` succeeds for me on aarch64-darwin :)

@niklaskorz it looks like @botnk only tries to build the package itself, and doesn't run the tests; is there a way to configure it so that it runs `shader-slang.passthru.tests` automatically in its usage of `nixpkgs-review`?

Reviewed-by: samestep <samestep@users.noreply.github.com>
