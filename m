From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix-secrets: init at 0.6.2
Date: Wed, 25 Nov 2026 08:14:15 +0000
Message-ID: <591061.r6053968625@nixpkgs.nixlore.dev>
In-Reply-To: <591061@nixpkgs.nixlore.dev>
References: <591061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591061#pullrequestreview-6053968625
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Guard completion generation in `nix-secrets-unwrapped` with `stdenv.buildPlatform.canExecute stdenv.hostPlatform`; it runs the target binary during the build and fails without native execution or emulation.
