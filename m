From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ReiKey: init at 1.4.2 [objective-see]
Date: Wed, 01 Apr 2026 09:57:21 +0000
Message-ID: <505018.c4168923585@nixpkgs.nixlore.dev>
In-Reply-To: <505018@nixpkgs.nixlore.dev>
References: <505018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505018#issuecomment-4168923585
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've realized that the set of packages `objective-see` provides do not really echo well with overall nix vision.

They require manual interaction with installers or hiding the paths written outside of the nix store for the user. And as such are actually a weak link in the chain, and could be easily exploited.

Closing these for now. And will ponder if there's a better approach to sandboxing or post-installation flow - that being said if I come up with anything healthy I'll reopen all relevant PRs again.
