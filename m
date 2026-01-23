From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: re-export missing builtins in lib
Date: Fri, 23 Jan 2026 09:33:33 +0000
Message-ID: <482743.c3789297267@nixpkgs.nixlore.dev>
In-Reply-To: <482743@nixpkgs.nixlore.dev>
References: <482743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482743#issuecomment-3789297267
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> except for impure ones like `currentSystem` `currentTime` and version related `nixVersion` `langVersion`, i dont see why others can't be exported through lib as well.

There are some more items in the list we probably want to discuss first before exposing in lib.

This can be done in the next PR ;)
