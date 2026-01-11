From: "n3tshift" <n3tshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Sun, 11 Jan 2026 13:43:26 +0000
Message-ID: <478773.c3734573828@nixpkgs.nixlore.dev>
In-Reply-To: <478773@nixpkgs.nixlore.dev>
References: <478773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773#issuecomment-3734573828
X-GitHub-Login: n3tshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Modifying OpenSSH is more reasonable than adding a new package.

yeah, thought about that initially too but wasn't sure that would be the way to go so decided to take a stab at writing a package from scratch

@philiptaron pinging you as you are listed as one of openssh's maintainers; hope that's alright. what do you reckon here? if this could be added into openssh what is the proper way of doing it? should this only be installed if a specific option is enabled? willing to try to make the changes
