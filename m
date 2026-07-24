From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.osmosdr: use lib.cmakeBool for PYTHON flag
Date: Fri, 24 Jul 2026 12:15:18 +0000
Message-ID: <545212.c5069742210@nixpkgs.nixlore.dev>
In-Reply-To: <545212@nixpkgs.nixlore.dev>
References: <545212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545212#issuecomment-5069742210
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, note that the `osmocom_fft` binary does not seems to run 👀

Thanks for the notice. That's sort of intentional - these are Python scripts that are meant to be run from within a development environment only (see [gnuradio/wrapper.nix](https://github.com/NixOS/nixpkgs/blob/9b863e4cd04b23c7cfb7751acddd08480116076f/pkgs/applications/radio/gnuradio/wrapper.nix#L65-L86)). If users will complain that they wish to use these `osmosdr_` executables outside a development environment, I'll see what I can do.
