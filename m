From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fw-fanctrl: Fails to start
Date: Sat, 19 Jul 2025 03:59:26 +0000
Message-ID: <426282.c3091488985@nixpkgs.nixlore.dev>
In-Reply-To: <426282@nixpkgs.nixlore.dev>
References: <426282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426282#issuecomment-3091488985
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the problem. The default config is not merged in.... I have to debug this. As a temporary workaround you could add one custom strategy with`hardware.fw-fanctrl.config.strategies`.
If you add this you should get your custom strategy and the default ones.
