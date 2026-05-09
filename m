From: "S0Rk69" <S0Rk69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libretranslate: Perpetual memory leak, not set up for production use.
Date: Sat, 09 May 2026 19:48:06 +0000
Message-ID: <498500.c4413526840@nixpkgs.nixlore.dev>
In-Reply-To: <498500@nixpkgs.nixlore.dev>
References: <498500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498500#issuecomment-4413526840
X-GitHub-Login: S0Rk69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, I use LibreTranslate on a small Debian server with Casa OS and I also experience a memory leak. The more I use the service, the more the amount of memory used increments and does not release. I imagine that in term it will consume all the memory and cause a crash of the machine. For now I've just settled for the service to recover after a while. I hope an update will soon be deployed to correct this.
