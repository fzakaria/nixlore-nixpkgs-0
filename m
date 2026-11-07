From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDL_mixer 3.1.2 through 3.2.4 Stack-based Buffer Overflow via FetchXLaw() in WAV Decoder
Date: Sat, 07 Nov 2026 14:21:03 +0000
Message-ID: <584454.c6708105984@nixpkgs.nixlore.dev>
In-Reply-To: <584454@nixpkgs.nixlore.dev>
References: <584454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584454#issuecomment-6708105984
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL_mixer 1.2.12-unstable-* is not between 3.1.2 and 3.2.4. https://github.com/libsdl-org/SDL_mixer/issues/907 states the bug was introduced in the SDL3 rewrite. I propose we close this
