From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapFirefox: add wrapped executable in $out/bin on macOS
Date: Sun, 12 Jul 2026 13:05:53 +0000
Message-ID: <539466.c4951283841@nixpkgs.nixlore.dev>
In-Reply-To: <539466@nixpkgs.nixlore.dev>
References: <539466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539466#issuecomment-4951283841
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please clarify which problem this PR is trying to solve? Is anything broken with the current wrapper? Are you invoking Firefox on MacOS from a terminal omitting LaunchServices (this is what `open Firefox.app` uses)? (Why?)

Having these answers would help assess if it's the right thing to do.
