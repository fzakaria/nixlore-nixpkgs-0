From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 32.0.1 -> 32.0.4
Date: Tue, 11 Nov 2025 09:18:41 +0000
Message-ID: <454996.r3447045408@nixpkgs.nixlore.dev>
In-Reply-To: <454996@nixpkgs.nixlore.dev>
References: <454996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454996#pullrequestreview-3447045408
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this change on top of these two PRs:

https://github.com/NixOS/nixpkgs/pull/460606
https://github.com/NixOS/nixpkgs/pull/460615

They fix the two broken plugins in the nixpkgs-review report. And I tested that they are working with this new version of OBS too.

(The plugins were broken due to upgrade to Qt 6.10, I don't think it had anything to do with the OBS update. FYI)

LGTM

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
