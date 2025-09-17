From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: add option to override timeZone
Date: Wed, 17 Sep 2025 09:44:35 +0000
Message-ID: <443248.c3302181681@nixpkgs.nixlore.dev>
In-Reply-To: <443248@nixpkgs.nixlore.dev>
References: <443248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443248#issuecomment-3302181681
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is really needed - I have not tested it, but should you not be able to specify `TZ` in the `extraConfig`,and then this would take precedence?

Or is the issue already at build time because `config.time.timeZone` is unset?
