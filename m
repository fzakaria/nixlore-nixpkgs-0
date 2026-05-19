From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] x265: fix i686 build
Date: Tue, 19 May 2026 20:40:25 +0000
Message-ID: <521388.c4491856674@nixpkgs.nixlore.dev>
In-Reply-To: <521388@nixpkgs.nixlore.dev>
References: <521388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521388#issuecomment-4491856674
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi tested locally and seems good, but just waiting for your signoff on this, or let me know if I should just go ahead and send it.

Btw, how did you notice this failure on staging? Is there a hydra staging jobset I'm not aware of, or are you locally checking staging for regressions? Also, are you specifically testing the i686 set, or is there some multilib depender of this package (perhaps steam?)?
