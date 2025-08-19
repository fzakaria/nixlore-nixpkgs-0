From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] automatic-ripping-machine: init at 2.17.4
Date: Tue, 19 Aug 2025 02:41:37 +0000
Message-ID: <427952.c3199021343@nixpkgs.nixlore.dev>
In-Reply-To: <427952@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952#issuecomment-3199021343
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just did some quick clean up.
However, current major blocker is pydvdid is not packaged in nixpkgs at the moment.
So it seems to be a classic X Y problem.

~It seems that pydvdid is mainly for Windows API, so might not need it.~
Confirmed that pydvdid does work on Linux as well.

But ARM does have a Linux guide here: (So it would seem that it can work on linux)
https://github.com/automatic-ripping-machine/automatic-ripping-machine/wiki/docker
