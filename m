From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] footage: don't build on darwin
Date: Sun, 28 Dec 2025 14:57:14 +0000
Message-ID: <471127.c3694805984@nixpkgs.nixlore.dev>
In-Reply-To: <471127@nixpkgs.nixlore.dev>
References: <471127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471127#issuecomment-3694805984
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You still didn't answer my question: Have you tested on darwin to ensure it didn't work, or have you found any notice from upstream that support for darwin was unintended?

> [This line](https://gitlab.com/adhami3310/Footage/-/blob/v1.3.2/Cargo.toml?ref_type=tags#L20) pulls in the `gdk4-x11` crate which from what I understand does not work on macOS. I am a bit out of my depth...

Cargo.lock is universal and it gets the same result on every platform. That also means it will pull in all dependencies.
