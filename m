From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klipper-flash: support can bus flashing, support flashing avr mcus
Date: Fri, 29 May 2026 12:11:38 +0000
Message-ID: <524434.c4574797732@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434#issuecomment-4574797732
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah welp, as I mentioned they only recently updated/changed the path of that script from `lib/canboot/flash_can.py` to `lib/katapult/flashtool.py`. I thought this change *was* already part of the klipper version on master, but it seems like it's not. It is in #508693 though, so I guess this PR just depends on that PR now? :sweat_smile: 

Edit: I could also just revert the paths, but then they'd need to be changed with #508593 being merged. Let me know if you prefer that ^^
