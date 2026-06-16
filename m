From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: wrap with pinentry-curses for runtime PATH
Date: Tue, 16 Jun 2026 15:26:41 +0000
Message-ID: <525809.c4720447928@nixpkgs.nixlore.dev>
In-Reply-To: <525809@nixpkgs.nixlore.dev>
References: <525809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525809#issuecomment-4720447928
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, should I make it opt-in or just leave it as is and closes this? HM module as far as i know, just add store path to "pinentry" json key of `~/.config/rbw/config.json`. Is it not respecting it's own config and uses pinentry from PATH anyway?
