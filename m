From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docs: what to do with commonmark directives?
Date: Fri, 18 Sep 2026 14:06:27 +0000
Message-ID: <560490.c5731156923@nixpkgs.nixlore.dev>
In-Reply-To: <560490@nixpkgs.nixlore.dev>
References: <560490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560490#issuecomment-5731156923
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking at the directives on the docs site side right now, and the original proposal from 2014 that everyone links to says that if no name is provided, it should fall back to ``. So unless it was agreed somewhere else that there shouldn't be a fallback, parsers should accommodate this.

I found [this extension for Sätteri](https://github.com/felixicaza/satteri-plugins/blob/main/packages/directive) to render directives, and it does not work with anonymous directives, but I don't know if this is because Sätteri doesn't parse them in the first place, or if we can vendor or PR the plugin to add support (it's just a couple of lines of code). [I asked on the Bruits Discord](https://discord.com/channels/1323452220817014876/1550502676436099132) and will update if I get an answer. But if the specification indeed allows for a fallback, then Sätteri may be open to upstreaming support.
