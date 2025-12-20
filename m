From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] pkgs/desktops/xfce: move panel plugins to top-level
Date: Sat, 20 Dec 2025 05:03:35 +0000
Message-ID: <472595.c3677390230@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595#issuecomment-3677390230
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A thought I had:

This is a tiny bit annoying because it means once the xfce library stuff is moved, we'll have to readjust the package inputs to use the top level ones again. Might be worth it just for ease of review here, but up to y'all.

If y'all don't wanna deal with that, other option could be, drop the changes here for adjusting the package inputs here, and I can make a separate PR to move the libraries first, and then open this again so those changes aren't necessary.
