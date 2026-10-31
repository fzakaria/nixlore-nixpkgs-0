From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: duckdb, aarch64 on hydra: log limit exceeded
Date: Sat, 31 Oct 2026 15:02:54 +0000
Message-ID: <570642.c6545100292@nixpkgs.nixlore.dev>
In-Reply-To: <570642@nixpkgs.nixlore.dev>
References: <570642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570642#issuecomment-6545100292
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like https://github.com/NixOS/nixpkgs/pull/579992 solved this: duckdb now builds on aarch64-linux on staging-next: https://hydra.nixos.org/build/351610627. expect this to reach master in a week or so.
