From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Can't copy on wayland (GNOME)
Date: Tue, 02 Sep 2025 06:07:59 +0000
Message-ID: <439041.c3243904972@nixpkgs.nixlore.dev>
In-Reply-To: <439041@nixpkgs.nixlore.dev>
References: <439041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439041#issuecomment-3243904972
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think putting it behind a `waylandSupport` flag that is enabled by default is reasonable.

Enough people are on Wayland and I don't think it'll add too much bloat for people who aren't.
With the flag, Xorg users can disable it if they really want to.
