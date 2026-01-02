From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: make xrandr a propagated build input
Date: Fri, 02 Jan 2026 16:25:20 +0000
Message-ID: <476233.r3623476781@nixpkgs.nixlore.dev>
In-Reply-To: <476233@nixpkgs.nixlore.dev>
References: <476233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476233#pullrequestreview-3623476781
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!
After excluding `xrandr` from my system, I see that `arandr` fails on master and works on this PRs.

I haven't really understood when should we use `propagatedBuildInputs` over `buildInputs`, from [stdenv dependency propagation docs](https://github.com/NixOS/nixpkgs/blob/c0b0e0fddf73fd517c3471e546c0df87a42d53f4/doc/stdenv/stdenv.chapter.md#dependency-propagation-ssec-stdenv-dependencies-propagated), I see it's usually used for interpreted languages like Python and important for cross compilation.
But why don't we need to put eg. `gtk3` into `propagatedBuildInputs` or why is `buildInputs` enough for compiled packages?

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
