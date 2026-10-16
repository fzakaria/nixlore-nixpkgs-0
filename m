From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Fri, 16 Oct 2026 10:48:38 +0000
Message-ID: <573955.c6213830567@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6213830567
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are still running an x86_64 factor, I am sure, because that is what gets built in `unwrapped.nix` explicitly. It is a nice try, though. Anyway, I do not plan to bring new architecture support to this release, but to hold off until after the release to buy some time to stabilise it. Eager testers can use nixpkgs-unstable any day anyhow.
