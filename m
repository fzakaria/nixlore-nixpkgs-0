From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Thu, 29 Jan 2026 10:10:17 +0000
Message-ID: <482629.c3816683822@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3816683822
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ┏━ 3 Errors:
> ┃ error: Cannot build '/nix/store/0pj6sj549ywdhd1aj4yr7pvwy8klk6rb-librelane-3.0.0.dev49.drv'.
> ┃        Reason: 1 dependency failed.
> ┃        Output paths:
> ┃          /nix/store/b0zi1dvf6vyc51403bvhwz9fssfvd6af-librelane-3.0.0.dev49
> ┃          /nix/store/sr6pdmrgq8k12vn40s0nblhdpsd58n41-librelane-3.0.0.dev49-dist
> ┃ error: Cannot build '/nix/store/iss2wprqz5ziczf9mach90az5j4l6zxw-magic-vlsi-8.3.593.drv'.
> ┃        Reason: 1 dependency failed.
> ┃        Output paths:
> ┃          /nix/store/h1hhhmzv40bvhvwn214zjzkydhv10pqm-magic-vlsi-8.3.593
> ┃ error: hash mismatch in fixed-output derivation '/nix/store/whn07qd0ns3qvswhfc1p2ilbmga8gaqy-source.drv':
> ┃          specified: sha256-5Mh2KUvtBOSab3s/Co/hWjKU4SQmY5UxWfrqqDz3q6c=
> ┃             got:    sha256-o9x29CDOtSQpQvTach6RaTJxRd2iTjyYi94ZjffUxVI=
> ```

I don't know how this could happen but here is a fix:
https://github.com/NixOS/nixpkgs/pull/485008
Or here is a upgrade also fixing this:
https://github.com/NixOS/nixpkgs/pull/485002
