From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Pass `env.RUSTFLAGS` only when specified or needed to fix builds
Date: Mon, 24 Nov 2025 22:56:09 +0000
Message-ID: <464707.c3573061655@nixpkgs.nixlore.dev>
In-Reply-To: <464707@nixpkgs.nixlore.dev>
References: <464707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464707#issuecomment-3573061655
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird I just noticed that the package is an ou-of-tree NUR package. Is the shadowing mechanism part of the package definition or part of the rustc behavior?
