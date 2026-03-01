From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: rework env handling in process.run_wrapper
Date: Sun, 01 Mar 2026 20:23:07 +0000
Message-ID: <493085.c3980956384@nixpkgs.nixlore.dev>
In-Reply-To: <493085@nixpkgs.nixlore.dev>
References: <493085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493085#issuecomment-3980956384
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the [output with `--debug`](https://gist.githubusercontent.com/Majiir/10ebf0352a3351c95abbde32f1d3b2c8/raw/a855b15d7c63e49b361ef6aed453afa3b8ccd6d2/gistfile1.txt).

I think it's working for `build`/`dry-activate` because those commands aren't reexec'ing, so the 25.11 version is used.
