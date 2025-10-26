From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [kernel] 6.17.3: using kernel 6.17.3 makes my system gradually slowdown/freeze over time
Date: Sun, 26 Oct 2025 18:49:23 +0000
Message-ID: <455594.c3448775669@nixpkgs.nixlore.dev>
In-Reply-To: <455594@nixpkgs.nixlore.dev>
References: <455594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455594#issuecomment-3448775669
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing here looks bad. Try running `perf top` when you're observing the slowdowns, it should tell you where CPU time is being spent.
