From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helion: init at 1.1.0.0
Date: Sat, 22 Aug 2026 19:54:56 +0000
Message-ID: <554503.c5382302572@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503#issuecomment-5382302572
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice cleanup!

> I threw everything and the kitchen sink at it... turns out most of it's not needed. Cleared them out one-by-one and it still seems functional, unless there's a use-case or feature I'm missing.

Nothing seem amiss. I have also tested with a controller to make sure nothing broke post cleanup.

One minor thing, Helion can use `pipewire` for it's audio output if available, so perhaps we should keep it? It will fallback to `alsa` if `pipewire` is unavailable.
