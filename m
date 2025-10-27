From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.05 backport] nodejs_24: 24.9.0 -> 24.10.0
Date: Mon, 27 Oct 2025 15:09:21 +0000
Message-ID: <450750.c3451777678@nixpkgs.nixlore.dev>
In-Reply-To: <450750@nixpkgs.nixlore.dev>
References: <450750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450750#issuecomment-3451777678
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 It looks like this backport broke `nodejs_24.aarch64_darwin` job on Hydra: https://hydra.nixos.org/build/311065515, with `test-runner-complex-dependencies.mjs`, `test-runner-global-setup-watch-mode.mjs` and `test-watch-file-shared-dependency.mjs` failing. Any idea if any of recent PRs should fix it?
