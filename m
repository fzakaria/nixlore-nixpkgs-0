From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Sun, 19 Apr 2026 11:02:32 +0000
Message-ID: <447173.c4275758865@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-4275758865
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have reviewed the code of this in depth, the design looks sane to me and the implementation too. I think we can merge this once system 260 lands. I would still would like to test this on real hardware before shipping it, but for this I have to wait systemd 260, correct @r-vdp ?

Yes, we use a feature from v260 indeed, previous versions would reject the generated loader.conf.
v260 is in staging-next currently, so should land on master soon-ish.
