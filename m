From: "svistoi" <svistoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrutiny,scrutiny-collector: 0.9.2 -> 0.9.3
Date: Sun, 09 Aug 2026 17:11:50 +0000
Message-ID: <550507.c5232723847@nixpkgs.nixlore.dev>
In-Reply-To: <550507@nixpkgs.nixlore.dev>
References: <550507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550507#issuecomment-5232723847
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you know if the update script isn't working correctly or if you've just been putting up these PRs before r-ryantm gets to it?

I got to it before r-ryantm.  Also I'm not sure if his update would update both the server and collector or 1 by 1.  I'll try to remember to wait next time =).

`nixpkgs-update update 'scrutiny 0.9.2 0.9.3'` worked in this case, but there were no npm hash updates.
