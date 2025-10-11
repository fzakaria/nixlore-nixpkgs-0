From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Sat, 11 Oct 2025 18:14:25 +0000
Message-ID: <450570.c3393561629@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3393561629
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy: Thank you for the response. I understand you put effort into this; both the cmake change itself, and the follow up discussions. I appreciate that.

I don't want to drag this out much further, but even after all that's been said, there's one thing I don't understand. I don't need this answered, I just want to say out loud what I'm thinking.

It's been argued that we need to pin old cmake behaviour either way, with cmake3 or with cmake4 + flag. If that are the only options, I guess cmake4 + flag is OK. But isn't there a third option, to introduce cmake4 and leave cmake be version 3 for a while longer? How much software is going to require cmake4 features in the next 6 months? Is pinning cmake4 for those packages going to be more work than pinning existing software to cmake3? Some people say cmake3 is EOL. I haven't seen any evidence of that, but even if it is, it's still the same software that has been working fine until now. What are we afraid of? That it doesn't get a patch update in the next 6 months (during a NixOS stable support period)? That some cmake dependency gets updated and it breaks cmake? That there'd be CVEs? Are we trying to protect users somehow? I don't want nixpkgs to so eager to "protect" me like that. The latest Ubuntu LTS (version 24.04) has cmake 3.28, and that's supported for years to come. If I were to decide, I'd keep cmake 3.x around as the default cmake until it causes a (real) problem -- I wouldn't want to do preemptive removal, because I don't see who benefits from that. I know cmake 3 must be removed from nixpkgs at _some_ point, but why do we have to be so eager to do it? The eager removal does seem to come at a cost to me. But it seems proponents of cmake3 removal see it the other way.

(This became 10x what I planned to write. Sorry :smile:)
