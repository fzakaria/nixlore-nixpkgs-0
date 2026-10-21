From: "mrjbq7" <mrjbq7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Wed, 21 Oct 2026 22:52:15 +0000
Message-ID: <573955.c6328326364@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6328326364
X-GitHub-Login: mrjbq7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> POPCNT
> It’s normal for this part to take a long time in my experience.

Is this part of the initial installation ? If so, I guess you're doing a "fresh bootstrap"? 

It could take 90 seconds (Apple M6) or 5+ minutes (slow intel chip).

In a terminal, you should not see it stuck, but instead printing ``Compiling............`` with a series of dots that represent progress before it continues loading the images that are part of the initial system image.
