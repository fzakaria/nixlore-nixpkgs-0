From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubectl-df-pv: Not callable as `kubectl df-pv`
Date: Mon, 07 Dec 2026 19:27:30 +0000
Message-ID: <598679.c7493593631@nixpkgs.nixlore.dev>
In-Reply-To: <598679@nixpkgs.nixlore.dev>
References: <598679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598679#issuecomment-7493593631
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are correct, and I had noticed this too when originally adding the package (my first ever!)

not sure how to handle this (i.e. rename (breaking) vs. just symlinking a second executable (ugly)); I personally just call `df-pv` directly since I don't really see any point in prefixing `kubectl ` just for it to un-prefix it to call out to the "plugin"
