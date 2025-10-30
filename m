From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Thu, 30 Oct 2025 17:04:02 +0000
Message-ID: <456256.c3469066702@nixpkgs.nixlore.dev>
In-Reply-To: <456256@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#issuecomment-3469066702
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, sounds like y'all are fine with a downstream patch until nix-darwin supports DTrace. Thanks!

FYI nix-darwin is a different project (nixos for mac), which uses nixpkgs for packages like this one. But yeah, this is our fault and we should accordingly carry a patch rather than making it your problem upstream :)
