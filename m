From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php84: enable reproducible phars
Date: Sun, 23 Nov 2025 11:35:57 +0000
Message-ID: <463814.r3497674660@nixpkgs.nixlore.dev>
In-Reply-To: <463814@nixpkgs.nixlore.dev>
References: <463814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463814#pullrequestreview-3497674660
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does the rest of @nixos/php think?

I do know that we strive for reproducibility, but I'm a somewhat uneasy with the maintenance cost of having our own C patches, short of the pros & cons for keeping vs. removing timestamps from build artifacts.

OK I didn't see the last answer from @ndossche. I'd strongly prefer a situation where this doesn't become a downstream patch in nixpkgs, but something we get into PHP itself. Thanks for looking at this and the feedback!
