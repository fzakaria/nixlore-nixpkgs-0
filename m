From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: doesn't work with umu-launcher
Date: Sun, 30 Nov 2025 15:51:33 +0000
Message-ID: <465252.c3592728507@nixpkgs.nixlore.dev>
In-Reply-To: <465252@nixpkgs.nixlore.dev>
References: <465252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465252#issuecomment-3592728507
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some packages, like Lutris, don't provide only a runtime to execute Windows applications using wine (or any derivatives), but act as a unified Game Hub. Lutris can install different emulation applications that are independent of NixOS and integrate those into the application. As a result, the packaging used (FHS) is a bit of a mess, but I don't know how this can be simplified to make it more reliable without changing (or breaking) half of the application's purpose.

Yeah, lutris is using a fhs wrapper, while umu is also using a steam-ish fhs wrapper. That is probably the reason of `W: Cannot run /sbin/ldconfig: Failed to execute child process “/sbin/ldconfig” (Too many levels of symbolic links)`.

@diniamo @MattSturgeon @LovingMelody Could you also take a look?
