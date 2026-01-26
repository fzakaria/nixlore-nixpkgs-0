From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bino3d: 2.5 -> 2.6, fix build, move to by-name
Date: Mon, 26 Jan 2026 00:38:03 +0000
Message-ID: <476484.r3704360921@nixpkgs.nixlore.dev>
In-Reply-To: <476484@nixpkgs.nixlore.dev>
References: <476484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476484#pullrequestreview-3704360921
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After rebooting to fix the GPU driver, the GLX errors are gone.
The other errors persist and also happen on the [last successful build](https://hydra.nixos.org/build/293783349). I tried `autoAddDriverRunpath` without luck, I have an Nvidia GPU and it gives a warning about an Intel i915 which could be related.

No regressions from my part, at least it works for you.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
