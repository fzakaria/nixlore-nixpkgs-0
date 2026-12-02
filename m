From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: use ld.bfd over ld.gold on Linux
Date: Wed, 02 Dec 2026 13:14:34 +0000
Message-ID: <596401.c7346568000@nixpkgs.nixlore.dev>
In-Reply-To: <596401@nixpkgs.nixlore.dev>
References: <596401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596401#issuecomment-7346568000
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you happen to compare the link times at all? 

Unfortunately no, I didn't try building this with gold on my machine. My laptop is really not that powerful so I was building it overnight with --cores 1 to avoid running out of memory during compilation so I'm not sure how the linker change affects things.
