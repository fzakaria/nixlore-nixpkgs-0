From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: fix build on musl
Date: Tue, 02 Jun 2026 16:43:18 +0000
Message-ID: <527130.c4604625343@nixpkgs.nixlore.dev>
In-Reply-To: <527130@nixpkgs.nixlore.dev>
References: <527130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527130#issuecomment-4604625343
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC Darwin works pretty much the same way in this regard, but haven't touched those in a long time so not 100% certain. But IIRC `platforms.all` means this will get built for windows too and I don't think it applies there at all? No idea what CMake does with the option there.
