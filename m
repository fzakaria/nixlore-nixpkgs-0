From: "jjsuperpower" <jjsuperpower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 21 Jan 2026 02:36:22 +0000
Message-ID: <479368.c3775856630@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3775856630
X-GitHub-Login: jjsuperpower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dumb question: What if the nix derivation downloaded the launcher during runtime instead of during the evaluation? Something like [https://github.com/jjsuperpower/hytale-nix/blob/100b440ac16e44f145e57af339bbf8ea6b063bd6/flake.nix](https://github.com/jjsuperpower/hytale-nix/blob/100b440ac16e44f145e57af339bbf8ea6b063bd6/flake.nix)?

I get that is not really the spirit of being purely deterministic, but wouldn't it alleviate the need to make a pull request every time the launcher updates? The launcher itself downloads and keeps the game up to date, which is impure from a derivation standpoint.
