From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] python3Packages.nltk: 3.9.4 -> 3.10.3
Date: Sun, 06 Sep 2026 23:27:41 +0000
Message-ID: <560686.c5562987857@nixpkgs.nixlore.dev>
In-Reply-To: <560686@nixpkgs.nixlore.dev>
References: <560686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560686#issuecomment-5562987857
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `paperless-ngx` will need a bump (or to be convinced this is fine)

Thanks, fixed by backporting the existing `paperless-ngx` NLTK dependency relaxation from #545023.
