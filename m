From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linphone: fix sdk hash
Date: Tue, 16 Dec 2025 15:15:46 +0000
Message-ID: <470785.c3661066995@nixpkgs.nixlore.dev>
In-Reply-To: <470785@nixpkgs.nixlore.dev>
References: <470785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470785#issuecomment-3661066995
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, I was hoping to avoid this. Looks like we're running into the nondeterminism issue with fetching submodules.

I will take some time this week to rewrite the fetcher to be more resilient against this nonsense.
