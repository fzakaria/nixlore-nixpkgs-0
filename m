From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-termfilechooser: set sysconfdir to /etc
Date: Mon, 23 Nov 2026 10:36:23 +0000
Message-ID: <591443.c7098212287@nixpkgs.nixlore.dev>
In-Reply-To: <591443@nixpkgs.nixlore.dev>
References: <591443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591443#issuecomment-7098212287
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you test if the user specific config work?
> And if there are 2 configs, one user local and the other is system-wide which one it uses?

Tested on linux-x86_64. The user-specefic config works with this pr. The config fallback chain is user xdg -> system-wide xdg.
