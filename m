From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 24 Aug 2026 11:06:58 +0000
Message-ID: <553430.c5394343980@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5394343980
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there's no practical use case for `udevSupport = false`?

i agree that it isn't going to be a common scenario at all


> Also, does this mean that `logindSupport` will be `false` on anything but elogind? In that case it should probably be an option like `logindProvider`, matching the existing `logind-provider` Meson option if anything, with `null` or `"none"` or whatever as an option.

correct. sure, if you're alright with such changes i can rework the PR. that sounds good.
