From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Sat, 28 Feb 2026 21:57:23 +0000
Message-ID: <493934.c3978043510@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3978043510
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this, I'll muck around a bit with it and see if I can come up with a fix... 

Agreed on the autotools options being annoying and very error-prone. Meson would be great but yeah, it would have to basically be an entirely separate package due to its position in the bootstrap chain.
