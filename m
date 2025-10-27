From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos: 12.12.1 -> 16.1.0
Date: Mon, 27 Oct 2025 10:58:26 +0000
Message-ID: <455656.c3450696415@nixpkgs.nixlore.dev>
In-Reply-To: <455656@nixpkgs.nixlore.dev>
References: <455656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455656#issuecomment-3450696415
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current minimum version of [Trilinos](https://github.com/trilinos/Trilinos) usable in a CMake-configured Xyce is 14.4. Versions **_after_** 16.1 have not been rigorously tested with Xyce and may not work properly.

As per https://github.com/Xyce/Xyce/blob/master/INSTALL.md
So this package should be compatible with xyce. Next xyce version will require CMake so updating xyce is inevitable.
