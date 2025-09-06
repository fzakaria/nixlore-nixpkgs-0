From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-{unwrapped,desktop}: 4.9.0 -> 4.10.0
Date: Sat, 06 Sep 2025 14:49:15 +0000
Message-ID: <435511.c3262329894@nixpkgs.nixlore.dev>
In-Reply-To: <435511@nixpkgs.nixlore.dev>
References: <435511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435511#issuecomment-3262329894
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> approving but cinny-desktop shouldn't be marked as broken, any info as to why would be good

I don't know where `cinny-desktop` should be marked as broken, only as insecure due to containing soup2 (which is marked as insecure) via the `soup2-sys` rust crate
