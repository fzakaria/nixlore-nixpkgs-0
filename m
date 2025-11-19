From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 19 Nov 2025 12:25:01 +0000
Message-ID: <460845.c3552443438@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#issuecomment-3552443438
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could I ask what the reasoning for all the revision-versioned microhs packages is?

For now, it is solely about making the versions available. There is no particular reason.

If you think that only having the latest version would be better, that is doable, but it will require bumping the boot compiler, and therefore also the Hugs compatibility patch, more frequently.

Perhaps we should check with upstream what the versioning policy is, if any?
