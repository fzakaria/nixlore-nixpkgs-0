From: "mattkang" <mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurk-rs: 0.6.4 -> 0.7.2
Date: Sun, 23 Nov 2025 04:45:09 +0000
Message-ID: <463811.c3567478377@nixpkgs.nixlore.dev>
In-Reply-To: <463811@nixpkgs.nixlore.dev>
References: <463811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463811#issuecomment-3567478377
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Done!

Just wanted to add that I've never packaged a rust app for nix before, and I'm not sure how we are supposed to be handling the `Cargo.lock` file. I have merely followed the pattern of previous PRs, but it looks like there are some build issues with crates that I do not get when building directly from the `gurk-rs` repo.
