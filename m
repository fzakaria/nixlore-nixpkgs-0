From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.28.2 -> 1.29.0
Date: Sun, 15 Mar 2026 20:15:14 +0000
Message-ID: <500182.c4063805272@nixpkgs.nixlore.dev>
In-Reply-To: <500182@nixpkgs.nixlore.dev>
References: <500182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500182#issuecomment-4063805272
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this failure on either x86_64-linux or aarch64-linux. If you run the build again, does the same thing happen or is this a spurious failure? The `installShellCompletion` failure is also suspicious; on my system I get completions generated fine.
