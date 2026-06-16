From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Tue, 16 Jun 2026 06:08:32 +0000
Message-ID: <531952.rc3418482766@nixpkgs.nixlore.dev>
In-Reply-To: <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev> <531952.patch.29c66c6eaac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#discussion_r3418482766
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix

It'd be nice to have some `shouldFail` cases for configobj, to exercise the type-checking. I put this comment over a couple examples from the INI tests. ^^

https://github.com/NixOS/nixpkgs/blob/567a49d1913ce81ac6e9582e3553dd90a955875f/pkgs/pkgs-lib/tests/formats.nix#L56-L61
