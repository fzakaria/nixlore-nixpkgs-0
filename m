From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fw-fanctrl: set default strategies
Date: Tue, 22 Jul 2025 17:54:25 +0000
Message-ID: <426756.c3104103084@nixpkgs.nixlore.dev>
In-Reply-To: <426756@nixpkgs.nixlore.dev>
References: <426756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426756#issuecomment-3104103084
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it doesn't work if `hardware.fw-fanctrl.config.strategies` is `null`, should we remove `lib.types.nullOr`?
