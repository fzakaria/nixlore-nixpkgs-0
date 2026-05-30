From: "cohei" <cohei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Sat, 30 May 2026 17:09:52 +0000
Message-ID: <453892.c4583515691@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-4583515691
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this. Since [v20.0.0](https://github.com/ryoppippi/ccusage/releases/tag/v20.0.0), ccusage has become a Rust-first CLI (native Rust binary), so this pnpm-based packaging is now outdated and would need a full rewrite. A Rust-based ccusage already exists in [numtide/llm-agents.nix](https://github.com/numtide/llm-agents.nix/tree/main/packages/ccusage) (currently v20.0.6), and upstream now ships its own runnable flake, so packaging it in nixpkgs no longer seems necessary.
