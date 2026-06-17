From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 26.05 mate desktop fails to render .webp and .avif files in eye-of-mate
Date: Wed, 17 Jun 2026 21:34:02 +0000
Message-ID: <532493.c4735747303@nixpkgs.nixlore.dev>
In-Reply-To: <532493@nixpkgs.nixlore.dev>
References: <532493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532493#issuecomment-4735747303
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on my system i only need `libavif` for avif and usually `webp-pixbuf-loader` is suggested for webp if your file manager doesn't already handle it. Is the issue specific to eye-of-mate? do other file managers have the same issue?

you can also look at `/run/current-system/sw/share/thumbnailers` to make sure that the thumbnailer files were placed correctly
