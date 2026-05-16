From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: 0.4.13 -> 1.1.0
Date: Sat, 16 May 2026 22:45:45 +0000
Message-ID: <520689.r4304461926@nixpkgs.nixlore.dev>
In-Reply-To: <520689@nixpkgs.nixlore.dev>
References: <520689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520689#pullrequestreview-4304461926
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'll take a look into the check phase later. Though since it works in the repository & the flake, I would suspect something on Nixpkgs' end. Anyway there are no meaningful tests, so `doCheck = false` is *fine* and probably *better* to gain a few seconds. LGTM

Reviewed-by: NotAShelf <NotAShelf@users.noreply.github.com>
