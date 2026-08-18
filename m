From: "ethanthoma" <ethanthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorn-cli: init at 1.3.30
Date: Tue, 18 Aug 2026 18:57:34 +0000
Message-ID: <458569.c5332690865@nixpkgs.nixlore.dev>
In-Reply-To: <458569@nixpkgs.nixlore.dev>
References: <458569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458569#issuecomment-5332690865
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased on master and updated to latest release v1.3.30.

- set `env.CLI_VERSION = finalAttrs.version` per review (upstream fixed https://github.com/gpu-mode/popcorn-cli/issues/25)
- re-enabled `versionCheckHook`, binary now reports 1.3.30
- dropped `openssl`/`pkg-config`: reqwest uses rustls-tls as of this release, no openssl in the lockfile

built locally on x86_64-linux, all 50 upstream tests pass and the version check succeeds.
