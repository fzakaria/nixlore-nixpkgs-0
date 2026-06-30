From: "LivResonata" <LivResonata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: compatibility tools missing fonts - displays missing character squares
Date: Tue, 30 Jun 2026 05:25:19 +0000
Message-ID: <527373.c4840179385@nixpkgs.nixlore.dev>
In-Reply-To: <527373@nixpkgs.nixlore.dev>
References: <527373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527373#issuecomment-4840179385
X-GitHub-Login: LivResonata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce the issue on steamtinkerlaunch, but I have logs for mpv: [FC_DEBUG=5 mpv --osd-font="Noto Sans" | Pastebin](https://pastebin.com/NXFB0baz)

Running `fc-cache -fr` also fixed the issue in mpv and made Noto Sans/Serif work with it.
