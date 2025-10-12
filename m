From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Sun, 12 Oct 2025 10:03:00 +0000
Message-ID: <448901.c3394120362@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3394120362
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building the derivation on both Darwin architectures, I still get the original hash for the pnpm deps, not the one from @randoneering. I will try to build on Darwin once more, but I assume it will still fail during the test phase.

I wanted to update to 0.1.4, 0.1.5 and now 0.1.6 to try and see whether the tests have been fixed, but the update is waiting for #451179. Since that will still take some time, I would be for merging this once my testing is done. When #451179 drops, we can update and see whether it helps with builds on Darwin. If not, we can then see whether to disable tests and build on Darwin anyway (since it seems to be otherwise working), or not.
