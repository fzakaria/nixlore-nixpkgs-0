From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing-relay: Support private relays
Date: Thu, 01 Oct 2026 17:38:11 +0000
Message-ID: <541149.c5936990134@nixpkgs.nixlore.dev>
In-Reply-To: <541149@nixpkgs.nixlore.dev>
References: <541149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541149#issuecomment-5936990134
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking the last two review comments as resolved since I haven't gotten any feedback in two weeks. Regarding the two topics:

* Reporting the token handling to upstream: [done](https://github.com/syncthing/syncthing/issues/10888). The maintainers however don't seem to think it merits the effort (and admittedly the potential "attack" is far-fetched and its impact very contained), so chances are it will remain as is.

* Changing the command building in `systemd.services.syncthing-relay.script`: While I am sure there are better ways of doing it, I looked up relevant functions on Noogle and asked clarifying questions, and I haven't gotten any feedback. The current command building works, so I consider it good enough. I am willing to change it, but it has to be some actionable feedback so I know what I even have to change it to (I'm not an expert in Nix and this is my first contribution).

@r-vdp If you are still active in the PR, feel free to re-open the comments if you think the topics remain unsolved.
