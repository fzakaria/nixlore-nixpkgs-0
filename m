From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.13.0 -> 1.14.1
Date: Sun, 12 Jul 2026 09:57:54 +0000
Message-ID: <540998.c4950761689@nixpkgs.nixlore.dev>
In-Reply-To: <540998@nixpkgs.nixlore.dev>
References: <540998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540998#issuecomment-4950761689
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered adding tray support for the `backrest` package and users can use it with `-tray` manually but `pkgs.backrest-tray` seemed like better user experience wise.

EDIT: I now remove the extra package, by providing a `backrest-tray` script in `pkgs.backrest`
