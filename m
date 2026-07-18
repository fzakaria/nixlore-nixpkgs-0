From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/run0: `enable = false` doesn't disable run0
Date: Sat, 18 Jul 2026 06:49:14 +0000
Message-ID: <543081.c5010295858@nixpkgs.nixlore.dev>
In-Reply-To: <543081@nixpkgs.nixlore.dev>
References: <543081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543081#issuecomment-5010295858
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether `security.pam.services.systemd-run0.enable = false;` would actually disable it...

would that even be particularly relevant security wise? after all one can also just run `systemd-run` to get basically the same thing
