From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: terminated by signal SIGSEGV
Date: Mon, 08 Jun 2026 07:35:13 +0000
Message-ID: <528958.c4646409754@nixpkgs.nixlore.dev>
In-Reply-To: <528958@nixpkgs.nixlore.dev>
References: <528958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528958#issuecomment-4646409754
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks similar to https://github.com/qutebrowser/qutebrowser/issues/8911. The problem seems to be in the graphics stack, so it's strange that it doesn't happen with falkon, but maybe it doesn't use hardware acceleration by default.
I have no idea, sorry.
