From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Sat, 29 Aug 2026 17:29:44 +0000
Message-ID: <516682.c5463839704@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-5463839704
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit adding the changes from https://github.com/logseq/og/pull/50 allowing the usage of Electron 40+ for OG

I did not review everything, but to be safe and to save filesize, I removed the minified `.js` part that was included in the PR and regenerated it from the `.ts` files.
