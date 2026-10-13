From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.3.160 -> 4.3.176
Date: Tue, 13 Oct 2026 04:21:11 +0000
Message-ID: <573116.c6138161359@nixpkgs.nixlore.dev>
In-Reply-To: <573116@nixpkgs.nixlore.dev>
References: <573116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573116#issuecomment-6138161359
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoops, sorry, I wasn't aware of that utility! Maybe it'd be good to have a line about not manually opening PRs like this and instead using nixpkgs-update directly in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md. My agent had read that doc but didn't choose to use nixpkgs-update, so it might be one useful place to be able control its behavior.

No prob. Yes, I think agent instructions at the top level would be a good idea; something for the committers to decide on as it becomes increasing relevant + the norm. Ideally we have automated checks, both locally with a tool and at the GH level, that enforce behavior.

> By the way, I do see https://nixpkgs-update-logs.nixos.org/beeper/2026-10-09.log tried to update to .173 but it's not in master, I guess maybe because #561494 wasn't merged yet to fix whatever issue was going on there, so maybe the updater will work now for .173.

Yes, my earlier PR was urgent bc the auto-updater was blocked. One more thing your agent should've checked is whether there was already a PR in place. I think that's in the guides, but easy to skip over.
