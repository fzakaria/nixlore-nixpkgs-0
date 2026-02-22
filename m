From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: General comments
Date: Sun, 22 Feb 2026 18:31:19 +0000
Message-ID: <493088.c3941494277@nixpkgs.nixlore.dev>
In-Reply-To: <493088@nixpkgs.nixlore.dev>
References: <493088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493088#issuecomment-3941494277
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, should I ping you in future PRs touching the recipe?

1. I am personally using it on Asahi Linux. I'm guessing that the majority of people using it from nixpkgs do so as well since there aren't many Linux friendly ARM consumer machines with GPUs that are powerful enough. The patch only changes the default so it can still be enabled if somebody is running with 4KB pages.
2. Noted, I'll drop it with 0.2.0 update.
3. Not really, just the default "build as much as possible from source" preference.
4. (See 2.)
