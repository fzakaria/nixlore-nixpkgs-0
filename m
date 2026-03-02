From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mame: use sdl3 directly; fix Darwin build
Date: Mon, 02 Mar 2026 04:29:10 +0000
Message-ID: <495586.c3981976142@nixpkgs.nixlore.dev>
In-Reply-To: <495586@nixpkgs.nixlore.dev>
References: <495586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495586#issuecomment-3981976142
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Apparently on Linux, it's still trying to build against SDL2 after all, for some reason. Guess I misread the log. Okay, I'll see what I can figure out.
