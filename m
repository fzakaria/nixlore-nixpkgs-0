From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: configure update script properly
Date: Fri, 27 Mar 2026 10:41:56 +0000
Message-ID: <503895.c4141712570@nixpkgs.nixlore.dev>
In-Reply-To: <503895@nixpkgs.nixlore.dev>
References: <503895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503895#issuecomment-4141712570
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe ban 0.* with something like `^dulwich-([1-9][0-9.]*)$`? Not pretty but does the job. Other fetchers unfortunately don't update the cargo hash AFAIK.
