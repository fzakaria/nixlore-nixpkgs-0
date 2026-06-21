From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shortwave: fix missing glib-networking buildInput
Date: Sun, 21 Jun 2026 00:24:05 +0000
Message-ID: <533663.r4539003676@nixpkgs.nixlore.dev>
In-Reply-To: <533663@nixpkgs.nixlore.dev>
References: <533663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533663#pullrequestreview-4539003676
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested and works, thanks! Had to unset my `GIO_EXTRA_MODULES` to reproduce the issue since it already contained the module, but I do run gnome.

Reviewed-by: lasandell <lasandell@users.noreply.github.com>
