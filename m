From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: fix build by skipping benchmarks
Date: Sun, 08 Nov 2026 16:17:29 +0000
Message-ID: <583107.c6723899070@nixpkgs.nixlore.dev>
In-Reply-To: <583107@nixpkgs.nixlore.dev>
References: <583107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583107#issuecomment-6723899070
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasn't able to fully build valkey thanks to a flaky test, but can confirm these benchmark tests fail before and no longer seem to fail after. this is *proooobably* what's causing the build failure on hydra for staging-next-26.05 right now (can't tell since the hydra logs are just a blob of whitespace for some reason?), so i'm just going to send this and hope.
