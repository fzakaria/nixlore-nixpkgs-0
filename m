From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.99.0 -> 1.99.1
Date: Thu, 22 Oct 2026 21:33:40 +0000
Message-ID: <574572.c6351805284@nixpkgs.nixlore.dev>
In-Reply-To: <574572@nixpkgs.nixlore.dev>
References: <574572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574572#issuecomment-6351805284
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt 

> if it's actually always broken

I deploy NixOS to and use raspberry pi zeros which are armv6, and have been for the past 12 months, for which armv6 has been working really well and I have fixed some bits in Nixpkgs for armv6. This has only just broken now, I haven't actually tested 1.99.1, only 1.99.0, so I found the wrong bump PR. I'll report it upstream if it persists.
