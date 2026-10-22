From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sameboy: 1.0.2 -> 1.0.5, modernize, add darwin support
Date: Thu, 22 Oct 2026 00:18:43 +0000
Message-ID: <577087.c6329538013@nixpkgs.nixlore.dev>
In-Reply-To: <577087@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087#issuecomment-6329538013
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. Everything should be resolved now. I also looked at the AUR package and they set `DESTDIR`, so I don't think we need the patch. Dropped it and it's seemingly all good, unless I'm missing something.
