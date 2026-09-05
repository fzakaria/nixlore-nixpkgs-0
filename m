From: "eero-lehtinen" <eero-lehtinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oklch-color-picker: add X11 runtime dependencies
Date: Sat, 05 Sep 2026 23:22:43 +0000
Message-ID: <560343.c5555478019@nixpkgs.nixlore.dev>
In-Reply-To: <560343@nixpkgs.nixlore.dev>
References: <560343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560343#issuecomment-5555478019
X-GitHub-Login: eero-lehtinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. I expanded the `auto_download = false` option to search for the executables and libraries more broadly in the latest version, it previously expected everything to be in an exact location. I'm also thinking of doing another PR to automatically patch `auto_download` to false and adding this as a runtime depenency so you don't need to manually install anything.
