From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parseable: 2.4.0 -> 2.5.1
Date: Tue, 09 Dec 2025 15:10:07 +0000
Message-ID: <460658.r3557970424@nixpkgs.nixlore.dev>
In-Reply-To: <460658@nixpkgs.nixlore.dev>
References: <460658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460658#pullrequestreview-3557970424
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, thanks!

> I feel like enough time has passed to reasonably expect CI to pass on that PR. Am I doing something wrong?

Some CI jobs are not required and slow (like the darwin ones), usually you don't need to worry about it.

Modifying `passthru.updateScript` to also update `LOCAL_ASSETS_PATH` would be nice, because the bot could produce correct updates which you can merge.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
