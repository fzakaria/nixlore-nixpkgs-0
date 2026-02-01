From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Sun, 01 Feb 2026 17:38:50 +0000
Message-ID: <485407.c3831528996@nixpkgs.nixlore.dev>
In-Reply-To: <485407@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#issuecomment-3831528996
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this PR ! A minor issue: when I run `NIXPKGS_ALLOW_INSECURE=1 nix run --impure github:nixos/nixpkgs/03afc32740c6eb18b9f038b2e6d05e033b9000a9#openclaw` it says there's no version: `OpenClaw 0.0.0 (unknown)`

Appears it needed the `package.json` to be copied over so it can read the version. There is another `build-info.json` file which the build creates and apparently is used for something else, but had the correct version.
