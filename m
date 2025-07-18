From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-prompt: 1.7.0 -> 1.10.0
Date: Fri, 18 Jul 2025 03:36:10 +0000
Message-ID: <426226.c3086590716@nixpkgs.nixlore.dev>
In-Reply-To: <426226@nixpkgs.nixlore.dev>
References: <426226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426226#issuecomment-3086590716
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, doesn't build locally for me either. Enqueued.

UPD: The root of the problem is failed build of documentation of `python3.12-sphinx-version-warning`, which is 7 years since last update. I think I'll just disable `sphinxHook`.
