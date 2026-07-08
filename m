From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: thunderbird-unwrapped (aarch64-linux)
Date: Wed, 08 Jul 2026 07:41:34 +0000
Message-ID: <538938.c4912501942@nixpkgs.nixlore.dev>
In-Reply-To: <538938@nixpkgs.nixlore.dev>
References: <538938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538938#issuecomment-4912501942
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, you could use `thunderbird-unwrapped` from an older nixpkgs commit in the  `nixos-26.05` branch, until the build in hydra succeeds again.
`1f01958ffb5b3545c96d9ef2f4e24c5e5e1eb846` (2026-06-29) with thunderbird version  `151.0.1` works.
