From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Mon, 27 Oct 2025 17:28:23 +0000
Message-ID: <456256.c3452499957@nixpkgs.nixlore.dev>
In-Reply-To: <456256@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#issuecomment-3452499957
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this failure on my machine (`aarch64-darwin`), but upstream says it does work on `aarch64-darwin`. Not sure why that is:

https://github.com/nextest-rs/nextest/blob/0f6b4cb9a45628669d8f2067dacab290e2e5c281/nextest-runner/Cargo.toml#L113-L122

I can run `cargo build` in the `cargo-nextest` repository directly, so something's weird about the Nix packaging. (Platforms are named subtly differently, maybe?) I haven't built this PR locally but I think a patch is a good idea here.
