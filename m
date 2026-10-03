From: "liljaylj" <liljaylj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgres-language-server: 0.25.2 -> 0.26.0
Date: Sat, 03 Oct 2026 22:08:16 +0000
Message-ID: <569218.c5973969442@nixpkgs.nixlore.dev>
In-Reply-To: <569218@nixpkgs.nixlore.dev>
References: <569218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569218#issuecomment-5973969442
X-GitHub-Login: liljaylj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds 

It's my first nixpkgs package update contribution.

I couldn't find any information about the package update process (I probably didn't search well). So the first thing I did was find out how this package is updated now and why it hasn't been updated for some time. That's how I saw that the r-ryantm bot updates packages using `nixpkgs-update`. It wasn't without problems, but I was able to update the package using `nixpkgs-update` locally. I did this with the command `nix run github:NixOS/nixpkgs-update -- update --nixpkgs-review --pr 'postgres-language-server 0.25.2 0.26.0'`.

It would be very helpful if there was a place where the entire process of contributing package updates in nixpkgs was described.
