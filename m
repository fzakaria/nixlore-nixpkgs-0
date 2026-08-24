From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird: Crashed on Empty Trash of IMAP account
Date: Mon, 24 Aug 2026 23:24:57 +0000
Message-ID: <556085.c5402838005@nixpkgs.nixlore.dev>
In-Reply-To: <556085@nixpkgs.nixlore.dev>
References: <556085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556085#issuecomment-5402838005
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure you are running unstable. I would suggest to figure out why, if it's not what you think you should do.

Apparently, it's same as: https://news2web.pasdenom.info/article.php?group=linux.debian.bugs.dist&id=1042954 And it's a regression with latest mesa 26.2 + kwin 6.7.3+. If you were to use 26.05, you probably wouldn't hit it because on release-26.05, it's still kwin 6.6.6 + mesa 26.1.8.

---

@K900 are KDE folks aware of this?
