From: "nirvdrum" <nirvdrum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.4.0 -> 1.7.0 (linux), 1.7.1 (darwin)
Date: Mon, 31 Aug 2026 14:32:26 +0000
Message-ID: <544808.c5479856491@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808#issuecomment-5479856491
X-GitHub-Login: nirvdrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I see the other PR is vibed. Not sure if that's against the nixpkgs policy. In case you want to match it, need [this line](https://github.com/NixOS/nixpkgs/pull/550556/changes/4c6df6729546cf35a3cb8499584348e953c9674a#diff-a75166ee2ae301dde345f4af453fdf1104f66f20c0726f5ceaa5b39ebcdb92d5R62)

@supermarin Assuming you're referring to #550556, I used LLM assistance and provided attribution, conforming to the [NixOS policy](https://github.com/NixOS/nix/blob/master/CONTRIBUTING.md#automationai-policy) as I understood it. If I did something wrong, please let me know. If it's in violation, pulling changes from that PR into this one probably isn't allowed either. Fortunately, I didn't vibe code anything -- I spent the better part of a weekend tracking down that crash, making sure I really understood what was going on (the `autoPatchelfHook` stuff was all new to me), and devising a fix for it.

I also reached out to the Fastmail team about not removing previous downloads so this could be mitigated in the meanwhile. Unfortunately, they only retain _current_ and _current - 1_ because they don't want anyone grabbing an older release. Homebrew is the other distribution I thought might be affected, but Fastmail isn't worried about that because they auto-update the Formula.

I don't particularly care which PR we merge, but the _fastmail-desktop_ package has been broken for almost two months. If there's an issue with my PR, please make a note over there. If this PR is the way we want to go, I'll stop updating #550556.
