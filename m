From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Sat, 27 Jun 2026 04:12:24 +0000
Message-ID: <535878.c4815172957@nixpkgs.nixlore.dev>
In-Reply-To: <535878@nixpkgs.nixlore.dev>
References: <535878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535878#issuecomment-4815172957
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `$dev/bin/curl-config` references build bash. I must have missed this on unstable, as I can also see the same there. I'll create a follow-up PR

Edit: Actually, how should we handle this? When cross building, shouldn't such configure scripts be executable?
