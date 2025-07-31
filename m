From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wyoming: faster-whisper: huggingface fails to download model
Date: Thu, 31 Jul 2025 23:27:42 +0000
Message-ID: <429974.c3141626042@nixpkgs.nixlore.dev>
In-Reply-To: <429974@nixpkgs.nixlore.dev>
References: <429974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429974#issuecomment-3141626042
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's me! Thanks for testing and reporting this.

I'm a bit torn between calling this cache or state and subsequently putting into /var/cache or /var/lib. Do you have any thoughts on this?

Also, I think we can just set `HF_HOME` instead to future-proof this.
