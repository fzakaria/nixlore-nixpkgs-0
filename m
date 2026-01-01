From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.joystick 20.1.9 -> 21.1.23
Date: Thu, 01 Jan 2026 23:16:58 +0000
Message-ID: <475960.c3704220086@nixpkgs.nixlore.dev>
In-Reply-To: <475960@nixpkgs.nixlore.dev>
References: <475960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475960#issuecomment-3704220086
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have set up Kodi on an embedded device without keyboard and with peripheral.joystick-21.1.23
it was possible to configure the GPIO pins as game pad . (That did not work with 20.1.9.)
When running peripheral.joystick shows three alternative input methods: udev, linux, and a third one,
but I've not tested how the add-on works with udev disabled in Kodi itself.
