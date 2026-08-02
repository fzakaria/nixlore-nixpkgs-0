From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 02 Aug 2026 22:19:23 +0000
Message-ID: <479026.c5160610428@nixpkgs.nixlore.dev>
In-Reply-To: <479026@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026#issuecomment-5160610428
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome! Thanks for the contribution as well. I've been curious to try Vanilla out.

It's not explicitly required--the bot should be able to update as it was, but this'll ensure it'll run off git commits. When a tagged release happens, it's preferred to migrate to using the tag instead of commits. You'll get notified every time the bot runs and builds the package, then you can comment a particular string and it'll be automatically merged.

Minor nit, you'll probably want to put the `passthru` snippet before the meta section. There's no official style guideline, but the general rule of thumb is put it near the bottom.

I haven't tested the package quite yet, but if a module is needed for it to work as intended, we'll probably want to expand this MR to include that.
