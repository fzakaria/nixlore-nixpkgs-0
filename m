From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2025-08-04 -> 2025-08-11
Date: Wed, 13 Aug 2025 05:34:37 +0000
Message-ID: <432742.c3182252016@nixpkgs.nixlore.dev>
In-Reply-To: <432742@nixpkgs.nixlore.dev>
References: <432742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432742#issuecomment-3182252016
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixpkgs-update-logs.nix-community.org/rust-analyzer-unwrapped/2025-08-11.log is the bot's update process. It did manage to build `rust-analyzer-unwrapped`. I think it's a strong hint of upstream  re-release happened that day.

Looking at https://github.com/rust-lang/rust-analyzer/actions/workflows/release.yaml there were at least 2 manual actions to push release that day (the merge-related entries):
- https://github.com/rust-lang/rust-analyzer/actions/runs/16888438764/job/47843886150
- https://github.com/rust-lang/rust-analyzer/actions/runs/16878518397/job/47810529036

Both updated the `2025-08-11` tag
