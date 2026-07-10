From: "PukPukov" <PukPukov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-init: boot time regression (1s slower)
Date: Fri, 10 Jul 2026 16:54:51 +0000
Message-ID: <539843.c4937601229@nixpkgs.nixlore.dev>
In-Reply-To: <539843@nixpkgs.nixlore.dev>
References: <539843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539843#issuecomment-4937601229
X-GitHub-Login: PukPukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unlikely, as systemd can track even firmware time. Probably it just counted it as kernel before. And stage 1 taking more time is noticeable even without stopwatch
