From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix build
Date: Mon, 16 Feb 2026 09:43:02 +0000
Message-ID: <490981.c3907441361@nixpkgs.nixlore.dev>
In-Reply-To: <490981@nixpkgs.nixlore.dev>
References: <490981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490981#issuecomment-3907441361
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's my bad. Shame the CI didn't catch it - I'm doing many such bulk updates and it's easy to miss a list here or there :(

Like: why does it show a proper number of rebuilds now - my PR was flagged as zero rebuilds while it should've been an eval failure.
