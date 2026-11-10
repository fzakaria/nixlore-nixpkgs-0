From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Tue, 10 Nov 2026 08:35:06 +0000
Message-ID: <583516.c6762806814@nixpkgs.nixlore.dev>
In-Reply-To: <583516@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516#issuecomment-6762806814
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @SuperSandro2000 for the review I've addressed all your feedback:

- Removed `wheel` from the build inputs.
- Moved the `libtins` override into `let`.
- Replaced the source substitutions with patches; `stubgen` now uses a `CMake` option.
- Dropped the `nanobind` pin by disabling Ouster's replacement for extra array-error details.

I've also updated the PR description to reflect these changes.

I also tested `OSF` playback and visualization on `x86_64-linux` and `aarch64-darwin`, and tested on native `aarch64-linux` hardware.

... and re-based on top of `master`. PTAL.
