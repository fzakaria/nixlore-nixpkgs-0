From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.14 -> 1.12.18
Date: Wed, 13 May 2026 22:51:53 +0000
Message-ID: <517294.c4445799452@nixpkgs.nixlore.dev>
In-Reply-To: <517294@nixpkgs.nixlore.dev>
References: <517294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517294#issuecomment-4445799452
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> short side/question: nixos-current-unstable with element 1.1i2.14 (and others) leading with gnome/wayland to an disconnect icon/task disconnect issue, similar to: #512444 - is this an known issue? is there a workaround (...planned?)

It's a known issue with electron versions 41 and 42. It has been [fixed](https://github.com/electron/electron/pull/51480) in version [41.5.2](https://github.com/electron/electron/releases/tag/v41.5.1), the fix for 42 will be in the next version.
