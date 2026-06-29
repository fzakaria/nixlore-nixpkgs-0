From: "trixmoe" <trixmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: Doesn't build on aarch64-darwin since June 22nd
Date: Mon, 29 Jun 2026 14:11:14 +0000
Message-ID: <535545.c4833514256@nixpkgs.nixlore.dev>
In-Reply-To: <535545@nixpkgs.nixlore.dev>
References: <535545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535545#issuecomment-4833514256
X-GitHub-Login: trixmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time of writing this, there is a successful build for [`firefox-unwrapped-152.0.3` for `x86_64-darwin`](https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/firefox-unwrapped.x86_64-darwin) at [2026-06-28 03:58:30 UTC](https://hydra.nixos.org/build/333217910), while [`aarch64-darwin` is has yet to have a new run](https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/firefox-unwrapped.aarch64-darwin) since [the last failed one](https://hydra.nixos.org/build/333217908) at 2026-06-26 22:19:14 UTC.

My random guess it's all just GC stuff? They both broke around the same time.
