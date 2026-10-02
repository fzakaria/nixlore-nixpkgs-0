From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: add system.nix and nixos-system support
Date: Fri, 02 Oct 2026 01:07:18 +0000
Message-ID: <545228.c5943672502@nixpkgs.nixlore.dev>
In-Reply-To: <545228@nixpkgs.nixlore.dev>
References: <545228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545228#issuecomment-5943672502
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I forgot about seeing this during summer travels...

It makes sense to match what `nixos-rebuild-ng` is doing for resolving the system to build, but I'm wondering whether it'd be better to let it handle the resolving rather than reimplement the logic... (somewhat cursed thought, `EDITOR=echo nixos-rebuild edit`.. ok, the sensible thing would probably be for it to grow a separate command for printing the resolved config file)

But well, absent that, I guess I'm fine with these changes too
