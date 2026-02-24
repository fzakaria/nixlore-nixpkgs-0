From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Tue, 24 Feb 2026 11:34:37 +0000
Message-ID: <464258.c3951095867@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3951095867
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[@shymega wrote](https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3948029420):
> I wonder if its viable to rely on Rollo's CDN for this derivation long-term though?

I'd say yes: [AUR is also using it](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=rollo-printer&id=c61d2594cc6cf754a3c6a96cb4aa30a12d9a864b#n13) and one successful download will be enough for our binary cache -- unless there is an update, of course.
