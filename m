From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Sun, 07 Jun 2026 15:54:45 +0000
Message-ID: <528561.c4643167086@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4643167086
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the idea, it didn't work for me but it was worth trying!

I also have some news:
`--disable-gpu` does make affected GUI apps display correctly, but even with that option there are occasional visual distorsions. It's rare but it does happen, usually when clicking on something that causes redrawing (ex: opening a new page/panel in FreeTube), and it's gone almost immediately.
