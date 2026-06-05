From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Fetch from URL instead of `requireFile`
Date: Fri, 05 Jun 2026 22:56:01 +0000
Message-ID: <450869.c4636225845@nixpkgs.nixlore.dev>
In-Reply-To: <450869@nixpkgs.nixlore.dev>
References: <450869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450869#issuecomment-4636225845
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be just because IA did not make a request from a residential IP address. I think the link is stable enough for use with `fetchurl`. Also there is no downside of switching to `fetchurl`: for those who cannot download from this URL, they can simply use the old workflow of manually adding the file to nix store.
