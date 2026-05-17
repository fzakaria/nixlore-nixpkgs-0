From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polonium removed but still supported by Plasma 6
Date: Sun, 17 May 2026 01:56:37 +0000
Message-ID: <520148.c4468829182@nixpkgs.nixlore.dev>
In-Reply-To: <520148@nixpkgs.nixlore.dev>
References: <520148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520148#issuecomment-4468829182
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that it still supports Plasma 6 is not the issue here even. It was removed because in all of the time since Plasma 6 was released, nobody has felt motivated to update the package in Nixpkgs to stop using the old Plasma 5 frameworks and use the Plasma 6 versions instead. Therefore, it was removed as part of an effort to remove those old Plasma 5 frameworks from Nixpkgs.

Even if it was still being maintained upstream, it would not be possible to just revert the commit, as it depends on something that was also removed. Someone would have to do the work to make it build against modern Plasma frameworks, and no one did that up until now or while the PR to drop it was open. But given that Polonium has been unmaintained upstream for almost two years now, it probably makes little sense for anyone to put in that work, especially when there is a maintained alternative.
