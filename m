From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-chess: add gnuchess as engine
Date: Fri, 14 Aug 2026 20:26:05 +0000
Message-ID: <503668.r4940906103@nixpkgs.nixlore.dev>
In-Reply-To: <503668@nixpkgs.nixlore.dev>
References: <503668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503668#pullrequestreview-4940906103
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could introduce it conditionally?

Also interesting to see how Debian handles this: https://packages.debian.org/bookworm/gnome-chess. Looks like they added hoichess (not packaged in nixpkgs AFAICT) as a dependency and other chess engines as suggestions. I'd say adding an engine conditionally in nixpkgs, while including that engine by default, sounds like a good compromise (no forced dep + good OOB experience).
