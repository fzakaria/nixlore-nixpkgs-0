From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: canvas graphics acceleration cannot be enabled
Date: Wed, 24 Jun 2026 04:14:07 +0000
Message-ID: <534771.c4785809191@nixpkgs.nixlore.dev>
In-Reply-To: <534771@nixpkgs.nixlore.dev>
References: <534771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534771#issuecomment-4785809191
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on X11 or Wayland? What's your Desktop Environment? Are you using Intel integrated GPU? Can you run krita with `QT_LOGGING_RULES=krita.opengl=true` and post the result?

Do note that sometimes appimage behave differently on this front because it can be missing graphics driver in the appimage runtime environment and fallsback
