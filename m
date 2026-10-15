From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zathuraPkgs.zathura_core
Date: Thu, 15 Oct 2026 16:37:20 +0000
Message-ID: <574439.c6197193000@nixpkgs.nixlore.dev>
In-Reply-To: <574439@nixpkgs.nixlore.dev>
References: <574439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574439#issuecomment-6197193000
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right. Sorry about that. ~~Check dependencies are necessary even if `doCheck = false;` because tests are now built unconditionally. I'll have to address this in #568046. Maybe I'll also get to enable tests on darwin.~~

I misremembered: tests can still be controlled with the `tests-x11` and `tests-wayland` meson flags. I'd appreciate it if you could try #568046. It would also be helpful if you could try with `doCheck = true;` for girara and zathura_core.
