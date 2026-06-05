From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Fetch from URL instead of `requireFile`
Date: Fri, 05 Jun 2026 22:49:40 +0000
Message-ID: <450869.c4636184396@nixpkgs.nixlore.dev>
In-Reply-To: <450869@nixpkgs.nixlore.dev>
References: <450869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450869#issuecomment-4636184396
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I am the maintainer now.

Anyways, I've compared the link I got rn with what another person in another country got. They seemed identical.

However, Internet Archive seems to have a different `signature` for the same version (and when I try to open it, it spits out `{"success":false}` JSON). Which, I guess, makes sense? It looks like some form of salt, but IDK how or when they choose to update it.

So it doesn't seem like those links are stable enough to be used. I'm gonna close this as "not planned". Feel free to file a new issue (or maybe update this one?) if needed
