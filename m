From: "eero-lehtinen" <eero-lehtinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oklch-color-picker: add X11 runtime dependencies
Date: Sun, 06 Sep 2026 00:02:04 +0000
Message-ID: <560343.c5555660570@nixpkgs.nixlore.dev>
In-Reply-To: <560343@nixpkgs.nixlore.dev>
References: <560343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560343#issuecomment-5555660570
X-GitHub-Login: eero-lehtinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw how did your `lazy.nvim` setup work already? The nvim plugin searched for the binary only in `~/.local/share/nvim/oklch-color-picker/`, so this install wouldn't be found by default. I guess the color parsing library would work already as it is in the library path, but not the picker application.
