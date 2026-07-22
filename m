From: "itsyunaya" <itsyunaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaypanel: init at 1.0.0
Date: Wed, 22 Jul 2026 14:05:09 +0000
Message-ID: <544536.c5047046727@nixpkgs.nixlore.dev>
In-Reply-To: <544536@nixpkgs.nixlore.dev>
References: <544536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544536#issuecomment-5047046727
X-GitHub-Login: itsyunaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the project requires ALSA support to be enabled when used with Pipewire, and doesn't handle the error gracefully when it's not present. I tested it myself just now and the crash occurs depending on if `services.pipewire.alsa.enable` is set to true or not in my Nix config.
