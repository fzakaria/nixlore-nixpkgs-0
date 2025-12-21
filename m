From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Sun, 21 Dec 2025 10:02:43 +0000
Message-ID: <472619.c3678654985@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#issuecomment-3678654985
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was curious why it was working before and turns out that before #469437 we were always using `pnpm_10` without overrides because `pnpm.configHook` was always using the toplevel one.

That isn't true actually. See https://github.com/NixOS/nixpkgs/blob/97f6e6fd6007f8925a797cbc463c9cbf1708a02a/pkgs/development/tools/pnpm/generic.nix#L75

Edit: oh nevermind. I see what you mean.
