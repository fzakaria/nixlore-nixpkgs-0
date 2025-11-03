From: "fooness" <fooness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/i18n: unsupported locales detected: "C"
Date: Mon, 03 Nov 2025 11:59:26 +0000
Message-ID: <458078.c3480168119@nixpkgs.nixlore.dev>
In-Reply-To: <458078@nixpkgs.nixlore.dev>
References: <458078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458078#issuecomment-3480168119
X-GitHub-Login: fooness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try `C.UTF-8`

That works. But, as written in my initial post under *Additional context*, that’s not what I want to use.

`C.UTF-8` is **not the same** as `C`. See, for example, here: https://unix.stackexchange.com/a/564305
