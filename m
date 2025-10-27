From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/build: re-expose `config` with its helper functions
Date: Mon, 27 Oct 2025 06:59:03 +0000
Message-ID: <455832.c3449783503@nixpkgs.nixlore.dev>
In-Reply-To: <455832@nixpkgs.nixlore.dev>
References: <455832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455832#issuecomment-3449783503
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More specifically, it's a simultaneous "move"-edit conflict with https://github.com/NixOS/nixpkgs/pull/448835, right? The lines added here [pkgs/os-specific/linux/kernel/build.nix](https://github.com/NixOS/nixpkgs/pull/448835/files#diff-c7f494e2dcea280c58e60c4833e7d34121e1c4df5decfef56f6a3d828c0ebc56R192-R199) just need to be updated to remove "pie" like in [‎pkgs/os-specific/linux/kernel/manual-config.nix‎](https://github.com/NixOS/nixpkgs/pull/449771/files#diff-fe8b36198699f918279e8aa4f40db39a65f6bfe2cecbd7947caab288d0451f52).

fwiw I'd rather suspect a merge error, considering that `"pie"` was set in the old `manual-config.nix` in the diff of #448835.
