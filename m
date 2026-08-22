From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-verify-units-hook: init
Date: Sat, 22 Aug 2026 22:06:21 +0000
Message-ID: <481855.c5382844881@nixpkgs.nixlore.dev>
In-Reply-To: <481855@nixpkgs.nixlore.dev>
References: <481855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481855#issuecomment-5382844881
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be cool if this could be run on all units in an entire nixos configuration, or a subset of them, but I'll leave that as a future idea for now.

This helps with unit files provided via `config.systemd.packages`, but most services are provided via the module system.

While out of scope of this PR, it would be interesting to think of a way to add something to `system.checks` for validating systemd module-built unit files. It could probably look similar to this check (or use a function provided by this?).
