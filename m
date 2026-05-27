From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions: update-extensions.py: format with ruff
Date: Wed, 27 May 2026 07:41:33 +0000
Message-ID: <524696.rc3309252424@nixpkgs.nixlore.dev>
In-Reply-To: <524696.rc3309049595@nixpkgs.nixlore.dev>
References: <524696@nixpkgs.nixlore.dev> <524696.rc3309049595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524696#discussion_r3309252424
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

Maybe we should decide on a formatter to use and document it with comments.

BTW, what is the current choice of Python linter(s) for this update script? `ruff check` shows no issues.
