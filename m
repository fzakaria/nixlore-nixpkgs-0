From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixVersions.nix_2_28: unbreak builds"
Date: Thu, 01 Jan 2026 20:05:41 +0000
Message-ID: <476006.c3704061607@nixpkgs.nixlore.dev>
In-Reply-To: <476006@nixpkgs.nixlore.dev>
References: <476006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476006#issuecomment-3704061607
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good. I can try poking at this and see if we could instead have a writableTmpDirAsHome? I think componentized builds use it for the purposes of unit tests and that seems to not have this issue. Did you have any luck with that or does that not work for different reasons?

Though yikes, unsandboxed builds is not exactly the best way to run nix.
