From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Wed, 04 Mar 2026 09:39:12 +0000
Message-ID: <491741.c3996364026@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#issuecomment-3996364026
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there a just 2.5 consumers? And if the claim that the classic linkcheck is broken for mdbook >= 0.5 is correct, those consumers would be broken as well, no?

I'd prefer not having both a broken variant and a straight up fork in tree if it's easy to avoid. And to me it looks like it was rather easy to avoid.
