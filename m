From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped-2_2: drop pcre
Date: Sun, 25 Oct 2026 17:09:12 +0000
Message-ID: <525960.c6400608199@nixpkgs.nixlore.dev>
In-Reply-To: <525960@nixpkgs.nixlore.dev>
References: <525960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525960#issuecomment-6400608199
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That way the only option is to mark nim 2.2 as broken.

@mweinelt I've pushed a PR (#578899) that does address this. It would I think be preferable to not break the nim compiler as nearly all of the nim packages do not require PCRE.
