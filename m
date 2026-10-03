From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 10:35:17 +0000
Message-ID: <569726.c5968344254@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5968344254
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lua ecosystem is a bit "special" in this regard. See @teto's comment here: https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-4273703894

> lua is not like other languages, they make breaking changes even on "minor" versions. 5.2 and 5.3 are practically different languages

> lua is popular in embedded where once you set on a version, you dont upgrade. This can be seen in the amybe more brittle package manager than in other languages, people would just bundle the dependencies.
For instance neovim uses 5.1 with no plan to upgrade, also because luajit only supports 5.1 and is a super fast interpreter.
