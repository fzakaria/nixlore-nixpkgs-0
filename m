From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: fix eval on cross
Date: Sat, 03 Jan 2026 13:20:56 +0000
Message-ID: <476334.c3707052374@nixpkgs.nixlore.dev>
In-Reply-To: <476334@nixpkgs.nixlore.dev>
References: <476334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476334#issuecomment-3707052374
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This stops an evaluation error with e.g. `nix eval --argstr crossSystem x86_64-cygwin -f. libcosmicAppHook`

Did anyone put `libcosmicAppHook` in `buildInputs`?
