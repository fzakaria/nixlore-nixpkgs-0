From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider auditing pushes to PR branches in CI
Date: Mon, 27 Apr 2026 15:01:03 +0000
Message-ID: <513833.c4328035469@nixpkgs.nixlore.dev>
In-Reply-To: <513833@nixpkgs.nixlore.dev>
References: <513833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513833#issuecomment-4328035469
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I expect the periodic labeller job makes much more sense for this than the merge queue, anyway, since you really want to audit potential risk at the time of hearing about credential compromise rather than having to monitor merge queue checks indefinitely going forward. But for https://github.com/NixOS/nixpkgs/issues/513827, identifying the PR in the queue would be very nice, so I’ve linked this discussion there :)
