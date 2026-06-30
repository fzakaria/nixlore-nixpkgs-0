From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 23:58:26 +0000
Message-ID: <537075.c4848936087@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#issuecomment-4848936087
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I would greatly prefer cherry‐picking the individual fixes [as Rust did](https://github.com/rust-lang/cargo/pull/17140) over picking up [almost 600 commits](https://github.com/libssh2/libssh2/compare/libssh2-1.11.1...6dc44da80e4ae2adfb188c1eefc5578c7bec0e67) spanning almost two years. That’s quite risky if we want to rush this through.
