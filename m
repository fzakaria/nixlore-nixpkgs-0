From: "NectoT" <NectoT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Mon, 20 Apr 2026 21:27:03 +0000
Message-ID: <501860.c4284396456@nixpkgs.nixlore.dev>
In-Reply-To: <501860@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#issuecomment-4284396456
X-GitHub-Login: NectoT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried using this package, but the resulting driftwm process is in a broken state - the compositor shows a black polka dot canvas, with only some shortcuts working. Amusingly I've managed to open Spectacle inside, so the screenshot below is taken straight from driftwm:
https://github.com/user-attachments/assets/aa25fa6f-494f-4958-a308-6917a570cf94

The only error type I see is this:
```
2026-04-20T20:22:21.324502Z ERROR smithay::backend::egl::ffi: [EGL] 0x300d (BAD_SURFACE) eglQuerySurface: eglQuerySurface
```
I also want to point out that driftwm author made a [flake.nix], which I've also tried:
- Using it directly with `builtins.getFlake` in my non-flake NixOS configuration failed, with some hash mismatch
- Using package definition ripped out of the flake lead to the same issues that I've mentioned above

I really want to try this display manager, so I hope that proper integration into NixOS will eventually be implemented.
