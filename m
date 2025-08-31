From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plowshare: upgrade spidermonkey dependency; modernize
Date: Sun, 31 Aug 2025 03:22:30 +0000
Message-ID: <437494.c3239714410@nixpkgs.nixlore.dev>
In-Reply-To: <437494@nixpkgs.nixlore.dev>
References: <437494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437494#issuecomment-3239714410
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> honestly you might be better off dropping the package seeing as it has not been touched upstream in 4 years. otherwise diff LGTM

Considering its zero maintainence effort and we're switching off a dep that needs to be regularly upgraded, i don't see a reason to not leave it around. If it starts breaking stuff, sure, but it doesn't seem to be causing harm atm.
