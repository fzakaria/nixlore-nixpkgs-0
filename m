From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1_3: create new event loop if not exists
Date: Sun, 12 Jul 2026 15:34:57 +0000
Message-ID: <540310.c4951745453@nixpkgs.nixlore.dev>
In-Reply-To: <540310@nixpkgs.nixlore.dev>
References: <540310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540310#issuecomment-4951745453
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not upstreamable, as 1.3 [has been EOL](https://www.sqlalchemy.org/download.html#:~:text=1.3.24%20%5Bchanges%5D-,EOL,-1.2%20%5BWhat%27s%20New) for over 5 years now. 1.4 is also EOL, so we might as well open an issue to track and drop sqlalchemy<2.0 in the near future after merging this one. (But for now I just wanted to fix the Hydra failures :smile:)
