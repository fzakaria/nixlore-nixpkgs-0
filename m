From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: turbo-unwrapped
Date: Tue, 18 Nov 2025 20:06:48 +0000
Message-ID: <462979.c3549383697@nixpkgs.nixlore.dev>
In-Reply-To: <462979@nixpkgs.nixlore.dev>
References: <462979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462979#issuecomment-3549383697
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by #457482.

Since the Modrinth breakage is already extant on `nixos-unstable`, can we merge this?

(More precisely, I think it's in the blast radius of the same Rust change that causes this issue, but I haven't bisected on it so I can't be sure. If someone's feeling motivated, the working commit I have pre-update is `7241bcbb4f099a66aafca120d37c65e8dda32717`)
