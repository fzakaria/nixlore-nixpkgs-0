From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk14: add libdecor to buildInputs for Wayland
Date: Tue, 30 Sep 2025 07:05:20 +0000
Message-ID: <447303.r3282913962@nixpkgs.nixlore.dev>
In-Reply-To: <447303@nixpkgs.nixlore.dev>
References: <447303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447303#pullrequestreview-3282913962
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Indeed, i overlooked this in the logs:
```
fltk> -- Warning: system libdecor doesn't satisfy version ≥ 0.2.0,
fltk> --          using bundled libdecor library instead.
```
https://github.com/fltk/fltk/blob/1d44c0ebae2736c51eaab755d45de44d12a75ed2/CMake/options.cmake#L357-L364

Indeed your PR makes this issue go away, so looks reasonable to me.

The wayland conditional also makes sense, looking at https://github.com/fltk/fltk/blob/1d44c0ebae2736c51eaab755d45de44d12a75ed2/CMake/options.cmake#L312. Thank you.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
