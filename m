From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 10:26:56 +0000
Message-ID: <485123.c3870815036@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870815036
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So enabling `services.displayManager` without also setting up a proper display manager will brick tty1?

I feel like if that is the case, there should be an assertion in place to prevent that. Especially considering this wasn't the behavior before, and some people will have displayManager explicitly enabled already

Not sure if that is feasible here
